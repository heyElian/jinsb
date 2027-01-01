@import UIKit;
@import QuartzCore;
#import "Tweak.h"

// Default settings
static NSString *hour = @"HH:mm";
static NSString *date = @"E dd/MM/yyyy";
static CGFloat fontSize1 = 15.0;
static CGFloat fontSize2 = 8.0;
static CGFloat timeWeight = 0.3;         // UIFontWeightSemibold

// Weak references to time views for refresh
static NSHashTable *trackedTimeViews = nil;
static NSString *lastPlain = nil;   // last rendered text; skip redundant relayout

#ifdef RL_TWEAK_H
// jinsb: the settings are edited in the app's "Tweaks" tab and read here before every rebuild of the string.
static void loadSettings(void) {
    NSString *t = rl_pref_string("2nd", "timeFormat"), *d = rl_pref_string("2nd", "dateFormat");
    if (t.length) hour = t;
    if (d.length) date = d;
    double s1 = rl_pref_double("2nd", "timeSize"), s2 = rl_pref_double("2nd", "dateSize");
    if (s1 >= 4) fontSize1 = s1;
    if (s2 >= 4) fontSize2 = s2;
    switch (rl_pref_choice("2nd", "timeWeight")) {
        case 0: timeWeight = UIFontWeightRegular; break;
        case 1: timeWeight = UIFontWeightMedium; break;
        case 3: timeWeight = UIFontWeightBold; break;
        default: timeWeight = UIFontWeightSemibold; break;
    }
}
#else
static void loadSettings(void) {}
#endif

static NSAttributedString *buildTimeString(void) {
    NSMutableAttributedString *finalString = [[NSMutableAttributedString alloc] init];
    loadSettings();

    NSDateFormatter *formatter1 = [[NSDateFormatter alloc] init];
    [formatter1 setDateFormat:hour];
    UIFont *font1 = [UIFont systemFontOfSize:fontSize1 weight:timeWeight];
    [finalString appendAttributedString:[[NSAttributedString alloc] initWithString:[formatter1 stringFromDate:[NSDate date]] attributes:@{NSFontAttributeName: font1}]];

    [finalString appendAttributedString:[[NSAttributedString alloc] initWithString:@"\n"]];

    NSDateFormatter *formatter2 = [[NSDateFormatter alloc] init];
    [formatter2 setDateFormat:date];
    [formatter2 setLocale:[NSLocale autoupdatingCurrentLocale]];
    UIFont *font2 = [UIFont systemFontOfSize:fontSize2 weight:UIFontWeightRegular];
    [finalString appendAttributedString:[[NSAttributedString alloc] initWithString:[formatter2 stringFromDate:[NSDate date]] attributes:@{NSFontAttributeName: font2}]];

    return finalString;
}

// Our string has no colour of its own: the view's colour, which the status bar fits to what is behind it, is kept.
static void setString(STUIStatusBarStringView *view, NSAttributedString *str) {
    UIColor *colour = view.textColor;
    view.attributedText = str;
    if (colour) view.textColor = colour;
}

// The colour of a status bar style, without its font.
static void applyStyleColor(STUIStatusBarStringView *view, id attributes) {
    @try {
        UIColor *colour = [attributes valueForKey:@"textColor"];
        if (![colour isKindOfClass:[UIColor class]] || [colour isEqual:view.textColor]) return;
        view.textColor = colour;
    } @catch (__unused NSException *e) {}
}

static void refreshTrackedViews(void) {
    NSAttributedString *str = buildTimeString();
    for (STUIStatusBarStringView *view in [trackedTimeViews allObjects]) {     // a copy: a hook can add a clock meanwhile
        if (view.window || view.superview) {
            view.numberOfLines = 2;                       // keep 2-line layout so the date isn't clipped
            view.textAlignment = NSTextAlignmentCenter;
            setString(view, str);
        }
    }
}

// The status bar's style sets one large font for the whole label. applyStyleAttributes: below keeps it away from our two
// lines, but only while the hook answers: when jinsb was closed, held back or slow, SpringBoard ran its own method, and time
// and date both stay in the large font until the text changes. So the font of the last character (the date) is looked at.
static void repairView(STUIStatusBarStringView *view, NSAttributedString *str) {
    NSString *text = view.text;
    if (!text.length || ![text isEqualToString:str.string]) return;          // not our text (another tweak's clock, a new minute)
    UIFont *font = [view.attributedText attribute:NSFontAttributeName atIndex:text.length - 1 effectiveRange:NULL];
    if (font && fabs(font.pointSize - fontSize2) < 0.1 && view.numberOfLines == 2) return;
    view.numberOfLines = 2;
    view.textAlignment = NSTextAlignmentCenter;
    setString(view, str);
    NSLog(@"[2nd] the clock had the status bar's font: set again");
}
// The known views every 2 s. All views of the status bars (a walk through every window) only at the start, after a pause of
// this timer (the hooks were not answering then either), and now and then while no view is known.
static void repairFonts(void) {
    static CFTimeInterval last, lastWalk; static unsigned ticks;
    CFTimeInterval now = CACurrentMediaTime(); BOOL paused = !last || now - last > 3; last = now;
    if (!paused && (++ticks & 1)) return;
    NSAttributedString *str = buildTimeString(); BOOL any = NO;
    for (STUIStatusBarStringView *view in trackedTimeViews.allObjects) if (view.window) { any = YES; if (!paused) repairView(view, str); }
#ifdef RL_TWEAK_H
    if (paused || (!any && now - lastWalk > 20)) { lastWalk = now; for (STUIStatusBarStringView *view in rl_find_views("STUIStatusBarStringView")) repairView(view, str); }
#endif
}

// Ticks every second but only rebuilds/relayouts when the minute string actually changes.
static void tickRefresh(void) {
    @try { repairFonts(); } @catch (__unused NSException *e) {}
    NSString *nowPlain = buildTimeString().string;
    if (lastPlain && [nowPlain isEqualToString:lastPlain]) return;
    lastPlain = nowPlain;
    refreshTrackedViews();
}

// GCD dispatch-source timer on the main queue: fires in ALL run-loop modes. An NSTimer in the
// default mode stays silent while SpringBoard's main loop idles in another mode -> the clock
// froze until a swipe forced a re-layout. This does not.
static dispatch_source_t timeRefreshTimer = nil;
static void startRefreshTimer(void) {
    if (timeRefreshTimer) return;
    timeRefreshTimer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, dispatch_get_main_queue());
    dispatch_source_set_timer(timeRefreshTimer, dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)),
                              (uint64_t)(1.0 * NSEC_PER_SEC), (uint64_t)(0.2 * NSEC_PER_SEC));
    dispatch_source_set_event_handler(timeRefreshTimer, ^{ tickRefresh(); });
    dispatch_resume(timeRefreshTimer);
}

#pragma mark - Time display

@class STUIStatusBarStringView;
// the clock view shows time + date on two lines and is remembered for the minute refresh
static void applyTimeString(STUIStatusBarStringView *view) {
    @autoreleasepool {
        view.textAlignment = NSTextAlignmentCenter;
        view.numberOfLines = 2;
        setString(view, buildTimeString());

        if (!trackedTimeViews)
            trackedTimeViews = [NSHashTable weakObjectsHashTable];
        [trackedTimeViews addObject:view];
    }
}

// The short time as the status bar writes it: "17:48", "5:48 PM" and, by region, "17.48" (Italy, Finland,
// Indonesia, ...), with seconds when another tool added them ("7.40.55 PM"). Nothing else may be in the text, so that a speed ("1.25 MB/s") is not taken for a clock.
static BOOL isClock(NSString *text) {
    if (text.length < 4 || text.length > 20) return NO;
    static NSRegularExpression *re; static dispatch_once_t once;
    dispatch_once(&once, ^{ re = [NSRegularExpression regularExpressionWithPattern:@"^[\\p{L}.\\p{Z}]{0,8}\\d{1,2}[:.]\\d{2}([:.]\\d{2})?[\\p{L}.\\p{Z}]{0,8}$" options:0 error:nil]; });
    return [re numberOfMatchesInString:text options:0 range:NSMakeRange(0, text.length)] > 0;
}

%group TimeDisplay

%hook STUIStatusBarStringView

- (void)applyStyleAttributes:(id)arg1 {
    // Two lines are our own string: the style would give time and date the status bar's large font. (The list of
    // tracked views alone does not tell: it is weak, and in jinsb the object standing for a view can go away before the view.)
    NSString *text = self.text;
    if (![trackedTimeViews containsObject:self] && !isClock(text) && !(text && [text rangeOfString:@"\n"].location != NSNotFound)) {
        %orig;
    } else if (arg1) {
        applyStyleColor(self, arg1);          // else the clock keeps an old colour: white on a light wallpaper
    }
}

- (void)setText:(NSString *)text {
    if (isClock(text)) {
        applyTimeString(self);
    } else {
        %orig(text);
    }
}

// iOS 27.1 (iPhone Duo, the vertical status column of the cover display): the clock is not set with setText: any
// more but with an attributed string (the short time with a tracking attribute). Our own two-line string comes
// through here too (applyTimeString sets attributedText) and must pass.
- (void)setAttributedText:(NSAttributedString *)text {
    NSString *plain = text.string;
    if (isClock(plain)) {
        applyTimeString(self);
    } else {
        %orig(text);
    }
}

- (void)didMoveToWindow {
    %orig;
    if (self.window && self.numberOfLines == 2) {
        setString(self, buildTimeString());
    }
}

%end

%end

%ctor {
    %init(TimeDisplay);

    dispatch_async(dispatch_get_main_queue(), ^{
        startRefreshTimer();
    });
#ifdef RL_TWEAK_H
    rl_pref_changed("2nd", ^{ lastPlain = nil; tickRefresh(); });
#endif
}
