//  LogText.m - the log in the language of the app. Log.strings has the lines, with the English format (or a whole fixed line)
//  as the key; a line that is not listed stays in English. rl_log and app_log come through here. The tags ([HOOK], ...) and
//  the values filled in for %@, %d and so on stay as the code gives them: only the fixed words of a line are translated.
#import <Foundation/Foundation.h>

static NSDictionary<NSString *, NSString *> *table(void) {
    static NSDictionary *d; static dispatch_once_t once;
    dispatch_once(&once, ^{ NSString *p = [NSBundle.mainBundle pathForResource:@"Log" ofType:@"strings"]; d = (p ? [NSDictionary dictionaryWithContentsOfFile:p] : nil) ?: @{}; });
    return d;
}
NSString *app_log_word(NSString *english) { return table()[english] ?: english; }
NSString *app_log_render(NSString *format, va_list arguments) { return [[NSString alloc] initWithFormat:app_log_word(format) arguments:arguments]; }
