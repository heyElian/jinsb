// 仿液态玻璃 - WenGins.dylib 里 DIInsFauxLiquidGlassView 的移植。数值都取自反汇编，括号里是原函数地址。

// 要加玻璃的视图。boxes 给出每块玻璃在视图里的位置，并顺便摆好按钮；radius 为 null 时用胶囊形（高度的一半）；hide 是要藏起来的自带背景；
// light 返回 true 表示视图现在是浅色。类名、方法名按抖音 41.7.0 核对过。
const TARGETS = [
  {
    name: "AWENormalModeTabBar", radius: null,
    // 胶囊高 60；两边留 8，竖直方向对齐抖音按钮的中线。拍摄按钮可以单独放到最右边的圆里（0x122f98：两块相隔 10，
    // 圆的直径就是胶囊的高度，其余按钮平分胶囊宽度减 8）。按钮还是抖音自己的，点击和长按都不变。
    boxes: (bar, w) => {
      const H = 60, EDGE = 8, GAP = 10, buttons = (bar.tabBarButtons() || []).filter(b => !b.isHidden());
      const f = buttons.length ? buttons[0].frame() : [0, 0, 0, 49], y = f[1] + f[3] / 2 - H / 2;
      const Plus = cls("AWENormalModeTabBarPlusButton"), plus = pref("plus") !== "原位" && Plus && buttons.find(b => b.isKindOfClass_(Plus)), rest = buttons.filter(b => b !== plus);
      slots = rest;
      if (!plus || !rest.length) { slots = buttons.filter(b => !Plus || !b.isKindOfClass_(Plus)); return [[EDGE, y, w - 2 * EDGE, H]]; }
      const W = w - 2 * EDGE - GAP - H, slot = (W - 8) / rest.length, x = EDGE + W + GAP;
      const place = (b, left, width) => { const [bx, by, bw, bh] = b.frame(); if (Math.abs(bx - left) > 0.25 || Math.abs(bw - width) > 0.25) b.setFrame_([left, by, width, bh]); };
      rest.forEach((b, n) => place(b, EDGE + 4 + n * slot, slot));
      place(plus, x, H);
      return [[EDGE, y, W, H], [x, y, H, H]];
    },
    restore: bar => bar.setNeedsLayout(),               // 抖音重新布局时会把按钮放回原处
    hide: ["backgroundView", "awe_blurView", "separatorLine", "skinContainerView"],      // (0x40df04) 原插件藏的也是这四个
    // 不用 awe_lightModeProgress：抖音只在一个实验开关打开时才保存它。背景色则每次切换都会更新。
    light: bar => { const blur = bar.awe_blurView(), color = blur && blur.backgroundColor(); return !!color && cls("CIColor").colorWithCGColor_(color.CGColor()).green() > 0.5; },
    after: (bar, box, dark) => indicator(bar, box, dark),
  },
  {
    // 首页顶栏：频道一条胶囊，左右按钮各一个圆。三个容器的名字按 41.7.0 的 setupNewUI 核对过。
    name: "AWEFeedTopBarContainer", radius: null, on: () => flag("top"), hide: [], restore: () => {}, light: () => false,
    boxes: (bar, w, h) => {
      const H = 36, y = h / 2 - H / 2, seen = v => { if (!v || v.isHidden() || v.alpha() < 0.05) return null; const r = bar.convertRect_fromView_(v.bounds(), v); return r[2] > 8 && r[3] > 8 ? r : null; };
      const disc = r => { if (!r) return null; const W = Math.max(H, Math.min(r[2], w / 2)), x = clamp(r[0] + r[2] / 2 - W / 2, 6, w - 6 - W); return [x, y, W, H]; };
      const left = disc(seen(bar.leftContainer())), right = disc(seen(bar.topRightContainer()) || seen(bar.discoverEntranceView())), mid = seen(bar.middleContainer()) || seen(bar.segmentControlView());
      if (!mid) return [left, null, right];
      const from = Math.max(mid[0], left ? left[0] + left[2] + 6 : 6), to = Math.min(mid[0] + mid[2], right ? right[0] - 6 : w - 6);
      return [left, to - from > 60 ? [from, y, to - from, H] : null, right];
    },
  },
];
let slots = [];                                         // 胶囊里的按钮（不含拍摄）

const TAG = 0x4c4731, INNER = TAG - 1;                  // 第 n 块玻璃的标记是 TAG + n；里面放图层的视图是 INNER
const MOST = 3;                                         // 一个视图最多几块玻璃
const flag = key => { const v = pref(key); return v == null || !!v; };      // 开关的值可能是 0 / 1
const clamp = (v, lo, hi) => Math.min(hi, Math.max(lo, v));
const rgba = (r, g, b, a) => cls("UIColor").colorWithRed_green_blue_alpha_(r / 255, g / 255, b / 255, a);
const white = a => rgba(255, 255, 255, a), black = a => rgba(0, 0, 0, a);

// 渐变的 colors 要的是 CGColor 对象。CGColor() 在脚本里可能只是一个数字（指针小于 2^53 时），放进数组就成了
// NSNumber，渐变不显示。让 CALayer 转一手，valueForKey 给回来的才是对象。
const scratch = cls("CALayer").layer();
const cg = color => { scratch.setBackgroundColor_(color.CGColor()); return scratch.valueForKey_("backgroundColor"); };

// (0x3f4180) configureDark:clearStyle:cornerRadius:highlight: 底栏固定传 clearStyle = YES，这里就是那一组数值。
function palette(dark, highlight) {
  if (highlight) return dark ? {
    body: [rgba(42, 48, 58, 0.05), rgba(12, 15, 20, 0.02)],
    spec: [0.22, 0.05, 0, 0.03, 0.12].map(white),
    rim: [0.58, 0.12, 0.10, 0.42].map(white),
  } : {
    body: [white(0.16), rgba(242, 246, 252, 0.08)],
    spec: [0.48, 0.12, 0, 0.05, 0.26].map(white),
    rim: [white(0.94), black(0.06), black(0.04), white(0.78)],
  };
  return dark ? {
    body: [rgba(18, 20, 24, 0.04), rgba(12, 14, 18, 0.02)],
    spec: null,
    rim: [0.06, 0.03, 0.03, 0.06].map(white),
  } : {
    body: [white(0.05), rgba(242, 246, 252, 0.03)],
    spec: null,
    rim: [0.06, 0.04, 0.04, 0.06].map(black),
  };
}

// (0x3f3e88) initWithFrame: 三层渐变：底色、镜面高光、只露出 1.1pt 描边的边缘光。
function buildLayers(root) {
  const gradient = (x0, x1, locations) => {
    const g = cls("CAGradientLayer").layer();
    g.setStartPoint_([x0, 0]); g.setEndPoint_([x1, 1]);
    if (locations) g.setLocations_(locations);
    root.addSublayer_(g);
    return g;
  };
  gradient(0.15, 0.85, null);
  gradient(0.08, 0.92, [0, 0.32, 0.62, 0.88, 1]);
  const rim = gradient(0.05, 0.95, [0, 0.35, 0.68, 1]), mask = cls("CAShapeLayer").layer();
  const clear = cls("UIColor").clearColor(), line = cls("UIColor").whiteColor();
  mask.setFillColor_(clear.CGColor()); mask.setStrokeColor_(line.CGColor()); mask.setLineWidth_(1.1);
  rim.setMask_(mask);
}

// (0x3f5a08) 最关键的一步：把系统材质自带的大半径模糊和灰膜压下去。
function thin(fx, level) {
  for (const part of fx.subviews()) {
    const name = String(part.class());
    if (name.includes("BackdropView")) {
      const layer = part.layer(), filters = layer.filters() || [];
      let found = false;
      for (const f of filters) if (f.valueForKey_("name") === "gaussianBlur") { f.setValue_forKey_(clamp(level * 18, 0, 20), "inputRadius"); found = true; }
      if (found) layer.setFilters_(filters);
      part.setAlpha_(found ? Math.min(1, 0.35 + 0.65 * level) : clamp(level, 0.05, 1));
    } else if (name.includes("VisualEffectSubview")) part.setAlpha_(0);      // clearStyle = YES；NO 时是 0.12 * level
  }
}

// (0x3f55a0) 玻璃后面的模糊
function applyFaux(fx, dark, highlight, level) {
  if (level <= 0.005) {
    fx.setEffect_(null);
    fx.setBackgroundColor_(dark ? cls("UIColor").colorWithRed_green_blue_alpha_(0.07, 0.09, 0.12, 0.22) : white(0.28));
  } else {
    fx.setBackgroundColor_(dark ? cls("UIColor").colorWithRed_green_blue_alpha_(0.06, 0.08, 0.11, 0.11) : white(0.14));
    fx.setEffect_(cls("UIBlurEffect").effectWithStyle_(dark ? 16 : 11));     // systemUltraThinMaterialDark / Light
  }
  const [body, spec, rim] = fx.viewWithTag_(INNER).layer().sublayers(), p = palette(dark, highlight);
  body.setColors_(p.body.map(cg)); spec.setColors_(p.spec ? p.spec.map(cg) : null); rim.setColors_(p.rim.map(cg));
}

// (0x403a10) 原生玻璃也不是直接用：样式要 clear，还要盖一层 tint，圆角走 cornerConfiguration。
function applyNative(fx, dark) {
  const effect = cls("UIGlassEffect").effectWithStyle_(1);                   // 0 = regular，1 = clear
  effect.setTintColor_(dark ? rgba(12, 16, 20, 0.14) : white(0.20));
  fx.setBackgroundColor_(cls("UIColor").clearColor());
  fx.setEffect_(effect);
}

const hasNative = () => !!cls("UIGlassEffect");
const settings = () => {
  const style = pref("style") || "高光", raw = pref("blur"), look = pref("look") || "跟随底栏";
  return { native: style === "原生" && hasNative(), highlight: style !== "清透", look, level: clamp(raw == null ? 15 : Number(raw), 0, 100) / 100 };
};

// (0x3f4c0c) syncLayerFrames
function layout(fx, target, [dx, dy, W, H]) {
  if (W < 2 || H < 2) return false;
  const half = Math.min(W, H) / 2, r = target.radius > 0 ? Math.min(target.radius, half) : half, box = [0, 0, W, H];
  fx.setFrame_([dx, dy, W, H]);
  const shell = fx.layer(), glass = fx.viewWithTag_(INNER), root = glass.layer();
  const native = settings().native;
  if (fx.respondsToSelector_("setCornerConfiguration:")) fx.setCornerConfiguration_(cls("UICornerConfiguration").configurationWithRadius_(cls("UICornerRadius").fixedRadius_(r)));
  shell.setCornerRadius_(native ? 0 : r); shell.setCornerCurve_("continuous"); shell.setMasksToBounds_(!native);       // 裁切会切掉原生玻璃的折射边
  glass.setHidden_(native); glass.setFrame_(box); root.setCornerRadius_(r); root.setCornerCurve_("continuous");
  const layers = root.sublayers(), i = 0.55;
  for (const l of layers) l.setFrame_(box);
  const path = cls("UIBezierPath").bezierPathWithRoundedRect_cornerRadius_([i, i, W - 2 * i, H - 2 * i], Math.max(0, r - i));
  layers[2].mask().setPath_(path.CGPath());
  return true;
}

function still(fn) {                                    // 不带隐式动画
  const T = cls("CATransaction");
  T.begin(); T.setDisableActions_(true);
  try { fn(); } finally { T.commit(); }
}

function attach(host, n) {
  const fx = cls("UIVisualEffectView").alloc().initWithEffect_(null), glass = cls("UIView").alloc().initWithFrame_([0, 0, 0, 0]);
  fx.setTag_(TAG + n); fx.setUserInteractionEnabled_(false);
  glass.setTag_(INNER); glass.setClipsToBounds_(true);
  buildLayers(glass.layer());
  fx.contentView().insertSubview_atIndex_(glass, 0);
  host.insertSubview_atIndex_(fx, 0);
  return fx;
}

// 只改图层的不透明度：抖音自己一直在改这些视图的 hidden 和 alpha，互不干扰，关掉时也好还原。
function background(host, target, shown) {
  for (const name of target.hide) {
    const part = host.call(name); if (!part) continue;
    const layer = part.layer(); if (layer.opacity() !== shown) layer.setOpacity_(shown);
  }
}

let on = true;
// full：重新设置效果；否则只同步尺寸，并再压一次滤镜（系统会在布局和回到前台时把它改回去，原插件也是每次重压）。
function update(host, target, full) {
  const s = settings(), old = []; for (let n = 0; n < MOST; n++) old.push(host.viewWithTag_(TAG + n));
  if (!on || (target.on && !target.on())) {
    const dot = host.viewWithTag_(DOT); if (dot && target.after) dot.removeFromSuperview();
    if (!old.some(Boolean)) return;
    for (const fx of old) if (fx) fx.removeFromSuperview();
    still(() => background(host, target, 1)); target.restore(host); return;
  }
  const dark = s.look === "跟随底栏" ? !target.light(host) : s.look === "深色", face = dark ? 2 : 1;
  still(() => {
    background(host, target, 0);
    const [, , w, h] = host.bounds(); if (w < 2 || h < 2) return;
    const boxes = target.boxes(host, w, h);
    for (let n = 0; n < MOST; n++) {
      let fx = old[n], all = full;
      if (!boxes[n]) { if (fx) fx.removeFromSuperview(); continue; }
      if (!fx) { fx = attach(host, n); all = true; }
      if (fx.overrideUserInterfaceStyle() !== face) { fx.setOverrideUserInterfaceStyle_(face); all = true; }      // 也用来记住上次是深是浅
      if (!layout(fx, target, boxes[n])) continue;
      if (all) s.native ? applyNative(fx, dark) : applyFaux(fx, dark, s.highlight, s.level);
      if (!s.native && s.level > 0.005) thin(fx, s.level);
    }
    if (target.after) target.after(host, boxes[0], dark);
  });
}
function refresh(full) { for (const t of TARGETS) for (const host of views(t.name)) { try { update(host, t, full); } catch (e) { log(t.name + ": " + e); } } }

for (const t of TARGETS) hook(t.name, "layoutSubviews", (self, orig) => { orig(); try { update(self, t, false); } catch (e) { log(t.name + ": " + e); } });
// 换标签页时底栏会在深浅之间过渡
hook("AWENormalModeTabBar", "switchToLightModeWithProgress:businessID:", (self, orig, progress, id) => { orig(progress, id); try { update(self, TARGETS[0], false); } catch (e) { log("light: " + e); } });
// ---- 视频铺到底栏下面 ----
// 抖音的视频列表底部固定留出一条底栏的高度（约束里的 tableViewBottomInsetForAllPlatform），玻璃后面只剩黑底。
// 不能直接改列表的尺寸：抖音一布局就按约束压回去，两边来回拉，画面会跳。所以让这个留白变成 0，由抖音自己铺满；
// 再像原插件（0x33e88）那样把文案和右侧按钮那一层压回原来的高度，它们就不会被底栏挡住。
let bar = 0, squeezed = 0;                              // 原来的留白；压缩后文案层的高度
const near = (a, b) => Math.abs(a - b) < 0.5;
const wanted = () => on && flag("full");
const inset = (self, orig) => { const v = orig(); if (v > 1) bar = v; return v > 1 && wanted() ? 0 : v; };
for (const name of ["AWEFeedLayoutContainer", "AWEFeedTableViewController"]) hook(name, "tableViewBottomInsetForAllPlatform", inset);

// 插件是中途注入的，已经在屏幕上的列表要请抖音重新铺一次，并停在同一个视频上。返回是否动过。
function relay(table) {
  const sup = table.superview(); if (!sup || !table.window()) return false;
  const H = sup.bounds()[3], old = table.frame()[3], short = H - old > 30 && H - old < 130;
  if (wanted() ? !short : !(bar && near(old, H))) return false;
  if (table.isTracking() || table.isDragging() || table.isDecelerating()) return false;       // 正在滑，下一轮再来
  const rows = table.numberOfSections() === 1 ? table.numberOfRowsInSection_(0) : -1, source = table.dataSource();
  if (rows < 0 || !source || source.tableView_numberOfRowsInSection_(table, 0) !== rows) return false;
  const Controller = cls("AWEFeedTableViewController"); let owner = table.nextResponder();
  for (let n = 0; owner && n < 8 && !owner.isKindOfClass_(Controller); n++) owner = owner.nextResponder();
  if (!owner || !owner.isKindOfClass_(Controller)) return false;
  const layout = owner.feedLayout(), who = layout && layout.respondsToSelector_("applyTableViewLayoutForAllPlatform") ? layout : owner;
  const [, top, w] = table.bounds(), at = rows ? table.indexPathForRowAtPoint_([w / 2, top + old / 2]) : null, View = cls("UIView"), animated = View.areAnimationsEnabled();
  View.setAnimationsEnabled_(false);
  try {
    who.applyTableViewLayoutForAllPlatform(); sup.layoutIfNeeded();
    if (rows && !near(table.frame()[3], old)) { table.beginUpdates(); table.endUpdates(); if (at) table.scrollToRowAtIndexPath_atScrollPosition_animated_(at, 1, false); }      // 空的一对 updates 只重算行高，不重建播放器
    table.layoutIfNeeded();
  } finally { View.setAnimationsEnabled_(animated); }
  log("视频高度 " + old + " → " + table.frame()[3] + "，父视图 " + H + "，留白 " + bar);
  if (near(table.frame()[3], wanted() ? H : H - bar)) total++; else tries++;
  return true;
}
let tries = 0, total = 0, told = false;                 // 铺不开（3 次）或者总是被改回去（20 次）就停手，不反复拉扯
function feeds() {
  if (tries >= 3 || total >= 20) return;
  for (const table of views("AWEFeedTableView")) { try { if (relay(table)) { if (!told) { told = true; after(1.5, () => tell(table)); } } } catch (e) { tries++; log("feed: " + e); } }
}
// 第一次铺开后记下当前视频里各层的尺寸；画面不对时从日志就能看出是哪一层没跟上
function tell(table) {
  const cell = table.visibleCells()[0]; let left = 40; if (!cell) return;
  const walk = (v, depth) => { const f = v.frame(); if (left-- <= 0 || f[3] < 300) return; log("层 " + "·".repeat(depth) + v.class() + " " + f.map(Math.round).join(",") + (v.isHidden() ? " 隐藏" : "")); if (depth < 7) for (const s of v.subviews()) walk(s, depth + 1); };
  log("层 列表 " + table.frame().map(Math.round).join(",") + " 偏移 " + Math.round(table.contentOffset()[1])); walk(cell, 0);
}

let moved = 0, since = 0;
hook("AWEPlayInteractionViewController", "viewDidLayoutSubviews", (self, orig) => {
  orig();
  if (!bar || !wanted() || moved > 30) return;
  const view = self.viewIfLoaded(); if (!view) return;
  const [x, y, w, h] = view.frame(); if (h < 300 || !near(y, 0) || near(h, squeezed)) return;
  const Table = cls("AWEFeedTableView");                // 详情页也用这个类，那里没有底栏，不能动
  let up = view.superview(); for (let n = 0; up && n < 8 && !up.isKindOfClass_(Table); n++) up = up.superview();
  if (!up || !up.isKindOfClass_(Table)) return;
  const H = up.frame()[3], sup = up.superview(); if (!near(h, H) || !sup || !near(H, sup.bounds()[3])) return;      // 列表还没铺满就不用压
  const now = Date.now(); if (now - since > 1000) { since = now; moved = 0; } if (++moved > 30) { log("文案层被反复改回，不再调整"); return; }
  squeezed = H - bar; view.setFrame_([x, 0, w, squeezed]); after(0.05, tidy);
});

// ---- 选中指示器（0x4023ac DIInsLiquidGlassIndicatorView、0x406f9c ~ 0x407e08）----
// 选「原生」且系统有 _UILiquidLensView 时，用系统标签栏自己的那个：切换时浮起来变成透镜，停下再落回去。
// 否则用原插件的半透明圆角块。脚本不能传动画闭包，所以弹簧用 CASpringAnimation，数值照原插件换算。
const DOT = TAG + 20;
let dotted = -1, moving = 0, drag = null;               // 现在停在第几个；移动到什么时候结束；正在拖动的状态
const spring = (layer, key, from, to, duration, damping) => {
  const a = cls("CASpringAnimation").animationWithKeyPath_(key), k = Math.pow(2 * Math.PI / duration, 2);
  a.setMass_(1); a.setStiffness_(k); a.setDamping_(2 * damping * Math.sqrt(k)); a.setInitialVelocity_(0.25);
  a.setFromValue_(from); a.setToValue_(to); a.setDuration_(a.settlingDuration()); layer.addAnimation_forKey_(a, "jinsb." + key);
};
const lens = () => { const L = cls("_UILiquidLensView"); return L && ["initWithRestingBackground:", "restingBackground", "setLifted:animated:alongsideAnimations:completion:"].every(m => L.instancesRespondToSelector_(m)) ? L : null; };      // 私有类，系统改了就不用
const chosen = () => slots.findIndex(b => b.status() > 0);                   // 0 普通，1 刷新中，2 选中
const lift = (dot, up) => { if (dot.respondsToSelector_("setLifted:animated:alongsideAnimations:completion:")) dot.call("setLifted:animated:alongsideAnimations:completion:", up, true, null, null); };
function dotAt(n, box) {                                // 第 n 个按钮上指示器的 [中心x, 宽]，都在底栏的坐标里
  const first = slots[0].frame(), f = slots[n].frame(), W = Math.max(44, Math.min((box[2] - 20) / slots.length + 10, 2 * (first[0] + first[2] / 2 - box[0] - 5)));
  return [clamp(f[0] + f[2] / 2, box[0] + 5 + W / 2, box[0] + box[2] - 5 - W / 2), W];
}
function indicator(bar, box, dark) {
  let dot = bar.viewWithTag_(DOT); const n = chosen();
  if (!flag("dot") || !box || !slots.length) { if (dot) dot.removeFromSuperview(); return; }
  if (drag) return;
  const Lens = settings().native ? lens() : null, H = box[3] - 10;
  if (dot && dot.isKindOfClass_(cls("UIVisualEffectView"))) { dot.removeFromSuperview(); dot = null; }
  if (dot && !!Lens !== (dot.accessibilityIdentifier() === "lens")) { dot.removeFromSuperview(); dot = null; }
  if (n < 0) { if (dot) dot.setHidden_(true); return; }
  const [x, W] = dotAt(n, box), fresh = !dot;
  if (!dot) {
    const pill = cls("UIView").alloc().initWithFrame_([0, 0, W, H]);
    if (Lens) { dot = Lens.alloc().initWithRestingBackground_(pill); dot.setAccessibilityIdentifier_("lens"); } else dot = pill;
    dot.setTag_(DOT); dot.setUserInteractionEnabled_(false);
    bar.insertSubview_aboveSubview_(dot, bar.viewWithTag_(TAG));
    dotted = n;
  }
  dot.setHidden_(false);
  const pill = Lens ? dot.restingBackground() : dot, color = dark ? white(0.16 * 0.85) : black(0.08);
  if (pill) { pill.setBackgroundColor_(color); pill.layer().setCornerRadius_(H / 2); pill.layer().setCornerCurve_("continuous"); }
  const y = box[1] + box[3] / 2, [old, high] = dot.center();
  if (fresh || (n === dotted && Date.now() > moving)) { if (fresh || !near(old, x) || !near(high, y) || !near(dot.bounds()[2], W)) { dot.setBounds_([0, 0, W, H]); dot.setCenter_([x, y]); } return; }
  if (n !== dotted) slide(dot, n, [x, y]);
}
function slide(dot, n, [x, y]) {
  const layer = dot.layer(), shown = layer.presentationLayer(), from = shown ? shown.position()[0] : dot.center()[0];
  dotted = n; moving = Date.now() + 500;
  dot.setCenter_([x, y]); spring(layer, "position.x", from, x, 0.36, 0.84);
  lift(dot, true); after(0.3, () => { if (!drag) lift(dot, false); });
}
hook("AWENormalModeTabBarGeneralButton", "setStatus:", (self, orig, status) => { orig(status); if (status > 0) after(0.02, () => { for (const bar of views("AWENormalModeTabBar")) update(bar, TARGETS[0], false); }); });

// 按住底栏左右拖动来切换。手势需要一个目标方法，脚本没有自己的类，就借用 accessibilityIncrement：底栏平时不会收到它。
const PAN = "jinsb.pan";
function pannable(bar) {
  for (const g of bar.gestureRecognizers() || []) if (g.name() === PAN) return;
  const g = cls("UIPanGestureRecognizer").alloc().initWithTarget_action_(bar, "accessibilityIncrement");
  g.setName_(PAN); g.setMaximumNumberOfTouches_(1); bar.addGestureRecognizer_(g);
}
hook("AWENormalModeTabBar", "accessibilityIncrement", (self, orig) => {
  let g = null; for (const one of self.gestureRecognizers() || []) if (one.name() === PAN) g = one;
  const state = g ? g.state() : 0, dot = self.viewWithTag_(DOT);
  if (!g || state === 0) return orig();
  if (!on || !dot || !slots.length) { drag = null; return; }
  const glass = self.viewWithTag_(TAG), x = g.locationInView_(self)[0];
  if (state === 1) { const box = glass.frame(); if (x < box[0] || x > box[0] + box[2]) return; drag = { box, hover: dotted, W: dot.bounds()[2], at: slots.map((b, n) => dotAt(n, box)[0]) }; lift(dot, true); }
  if (!drag) return;
  if (state <= 2) {
    const v = Math.abs(g.velocityInView_(self)[0]), sx = 1 + Math.min(0.08, v / 3200), sy = 1 - Math.min(0.03, v / 6400);        // (0x4079cc)
    const cx = clamp(x, drag.box[0] + 5 + drag.W / 2, drag.box[0] + drag.box[2] - 5 - drag.W / 2);
    still(() => { dot.setCenter_([cx, drag.box[1] + drag.box[3] / 2]); dot.setTransform_([sx, 0, 0, sy, 0, 0]); });
    drag.hover = drag.at.reduce((best, c, n) => Math.abs(c - cx) < Math.abs(drag.at[best] - cx) ? n : best, 0);
    return;
  }
  const { hover, box } = drag, was = chosen(), go = state === 3 && hover !== was, n = go ? hover : Math.max(0, was); drag = null;
  still(() => dot.setTransform_([1, 0, 0, 1, 0, 0]));
  slide(dot, n, [dotAt(n, box)[0], box[1] + box[3] / 2]);
  if (go) { const b = slots[hover]; b.onTouchUpInside_(b.singleTapGes()); }       // 和点一下那个按钮一样
});

// ---- 评论区和弹出面板 ----
// 原插件对每个面板都是同一套（0x42cfb8、0x42d1f0）：宽度占 85% 以上的实色底全部去掉，再在最底下垫一块玻璃。
// 抖音的分享、长按菜单等面板都是 DUXBasicSheet，一处就够。面板上字多，玻璃要厚一些，否则看不清。
const PANE = TAG + 9;
const PANELS = [
  { name: "_TtC33AWECommentPanelContainerSwiftImpl35CommentContainerInnerViewController", method: "viewDidLayoutSubviews", key: "comment", radius: 26, view: vc => vc.viewIfLoaded() },
  { name: "_TtC28AWECommentInputViewSwiftImpl25CommentInputContainerView", method: "layoutSubviews", key: "comment", radius: 1, low: 30, view: v => v },
  { name: "DUXBasicSheet", method: "viewDidLayoutSubviews", key: "sheet", radius: 26, view: vc => vc.contentView() },
];
let open = [];                                          // 正显示的面板 { host, panel, cleared, last }
const tone = v => { const c = v.backgroundColor(); if (!c) return null; const k = cls("CIColor").colorWithCGColor_(c.CGColor()); return k ? { a: k.alpha(), g: k.green(), c } : null; };
function clean(pane, into, wide) {
  let found = null, left = 160;
  const walk = (v, depth) => {
    for (const s of v.subviews()) {
      if (left-- <= 0) return;
      const w = s.bounds()[2]; if (w < wide * 0.85 || s.tag() === PANE) continue;
      const name = String(s.class()); if (/Web|Lynx|Image|Label|Button|TextView|TextField|Player/.test(name)) continue;
      const t = tone(s);
      if (t && t.a > 0.4) { if (found === null) found = t.g > 0.5; pane.cleared.push([s, t.c]); s.setBackgroundColor_(w < wide * 0.97 ? t.c.colorWithAlphaComponent_(0.35) : cls("UIColor").clearColor()); }      // 窄一点的是卡片，留一层淡淡的底
      if (depth < 9) walk(s, depth + 1);
    }
  };
  const own = tone(into); if (own && own.a > 0.4) { found = own.g > 0.5; pane.cleared.push([into, own.c]); into.setBackgroundColor_(cls("UIColor").clearColor()); }
  walk(into, 0);
  return found;
}
function panel(host, p) {
  if (!on || !flag(p.key) || !host || !host.window()) return;
  const into = host.isKindOfClass_(cls("UIVisualEffectView")) ? host.contentView() : host, [, , W, H] = into.bounds(); if (W < 200 || H < (p.low || 80)) return;
  let fx = into.viewWithTag_(PANE), pane = open.find(o => o.into.isEqual_(into));
  if (!pane) { pane = { host, into, p, cleared: [], last: 0 }; open.push(pane); }
  const now = Date.now();
  still(() => {
    if (!fx || now - pane.last > 250) {
      pane.last = now; const light = clean(pane, into, W);
      if (!fx) {
        fx = attach(into, PANE - TAG);
        const dark = light === null ? into.traitCollection().userInterfaceStyle() === 2 : !light, t = clamp(Number(pref("tint") == null ? 50 : pref("tint")), 0, 100) / 100, color = dark ? rgba(22, 23, 26, t) : white(t);
        fx.setOverrideUserInterfaceStyle_(dark ? 2 : 1);
        if (settings().native) { const g = cls("UIGlassEffect").effectWithStyle_(0); g.setTintColor_(color); fx.setEffect_(g); }
        else { fx.setEffect_(cls("UIBlurEffect").effectWithStyle_(dark ? 17 : 12)); fx.setBackgroundColor_(color); const [body, spec, rim] = fx.viewWithTag_(INNER).layer().sublayers(), q = palette(dark, settings().highlight); body.setColors_(q.body.map(cg)); rim.setColors_(q.rim.map(cg)); }
      }
    }
    if (pane.cleared.length > 400) pane.cleared = pane.cleared.slice(-200);
    const f = fx.frame(); if (!near(f[2], W) || !near(f[3], H + p.radius)) layout(fx, p, [0, 0, W, H + p.radius]);      // 下边多伸出一截，底部就没有圆角
  });
}
function closePanes(all) {
  open = open.filter(o => {
    if (!all && o.host.window()) return true;
    if (all) { const fx = o.into.viewWithTag_(PANE); if (fx) fx.removeFromSuperview(); for (const [v, c] of o.cleared) v.setBackgroundColor_(c); }
    return false;
  });
}
for (const p of PANELS) if (cls(p.name)) hook(p.name, p.method, (self, orig) => { orig(); if (on && flag(p.key)) { try { panel(p.view(self), p); } catch (e) { log(p.key + ": " + e); } } });
every(1, () => { if (!open.length) return; closePanes(false); for (const o of open) { try { panel(o.host, o.p); } catch (e) { log(o.p.key + ": " + e); } } });       // 列表滚动时新出来的格子

// ---- 视频底部的分割线 ----
// 列表铺满以后，原来贴着底栏的一条 2pt 深色线就露在视频中间了。只认「全宽、3.5pt 以内、不透明深色、贴着文案层底边」的视图。
let lines = [], lineTold = 0;
function dropLines(table) {
  if (!squeezed || !wanted()) return;
  for (const cell of table.visibleCells()) {
    const W = cell.bounds()[2]; let left = 120;
    const walk = (v, top, depth) => {
      for (const s of v.subviews()) {
        if (left-- <= 0) return;
        const [, y, w, h] = s.frame(); if (w < W * 0.95 || h <= 0) continue;
        const end = top + y + h;
        if (h <= 3.5) {
          if (Math.abs(end - squeezed) > 8 || s.layer().opacity() < 0.05) continue;
          const t = tone(s); if (!t || t.a < 0.8 || t.g > 0.3) continue;
          s.layer().setOpacity_(0); lines.push(s); if (lineTold++ < 3) log("分割线 " + s.class() + " 在 " + v.class() + "，高 " + h);
        } else if (h > 10 && depth < 9) walk(s, top + y, depth + 1);
      }
    };
    walk(cell, 0, 0);
  }
  if (lines.length > 40) lines = lines.slice(-20);
}
const tidy = () => { for (const table of views("AWEFeedTableView")) { try { if (table.window()) dropLines(table); } catch (e) { log("line: " + e); } } };

const again = () => { feeds(); refresh(true); tidy(); for (const bar of views("AWENormalModeTabBar")) pannable(bar); after(0.1, () => refresh(false)); };      // 设置 effect 之后系统下一轮才建好滤镜，再压一次
again();
const reset = () => { tries = total = 0; drag = null; closePanes(true); if (!wanted()) { for (const l of lines) l.layer().setOpacity_(1); lines = []; } for (const t of TARGETS) for (const host of views(t.name)) t.restore(host); again(); };
onPrefs(reset);
onSwitch(state => { on = state; reset(); });
every(2, () => { feeds(); tidy(); refresh(false); });
