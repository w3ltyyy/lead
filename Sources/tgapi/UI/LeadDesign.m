#import "LeadDesign.h"
#import "Headers.h"

NSString *const kLeadTweakVersion = @"2.0.4";
NSString *const kLeadTweakBuild = @"123";
NSString *const LeadSettingsDidChangeNotification = @"LeadSettingsDidChangeNotification";

static BOOL sLeadNeedsRestart = NO;

#pragma mark - Basics

UIFont *LeadFont(CGFloat size, UIFontWeight weight) {
  return [UIFont systemFontOfSize:size weight:weight];
}

UIFont *LeadRoundedFont(CGFloat size, UIFontWeight weight) {
  UIFont *base = [UIFont systemFontOfSize:size weight:weight];
  UIFontDescriptor *rounded = [base.fontDescriptor fontDescriptorWithDesign:UIFontDescriptorSystemDesignRounded];
  return rounded ? [UIFont fontWithDescriptor:rounded size:size] : base;
}

void LeadSelectionHaptic(void) {
  UISelectionFeedbackGenerator *generator = [UISelectionFeedbackGenerator new];
  [generator selectionChanged];
}

void LeadImpactHaptic(UIImpactFeedbackStyle style) {
  UIImpactFeedbackGenerator *generator = [[UIImpactFeedbackGenerator alloc] initWithStyle:style];
  [generator impactOccurred];
}

void LeadSpring(NSTimeInterval duration, CGFloat damping, void (^animations)(void), void (^completion)(BOOL finished)) {
  [UIView animateWithDuration:duration
                        delay:0
       usingSpringWithDamping:damping
        initialSpringVelocity:0.4
                      options:UIViewAnimationOptionBeginFromCurrentState | UIViewAnimationOptionAllowUserInteraction
                   animations:animations
                   completion:completion];
}

void LeadSetBool(NSString *key, BOOL value) {
  if (key.length == 0) return;
  NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
  [defaults setBool:value forKey:key];
  // Diagnostics switch themselves off 30 minutes after they're turned on.
  if ([key isEqualToString:kLeadDiagnostics]) [defaults removeObjectForKey:@"LeadDiagnosticsSince"];
  [defaults synchronize];
  // These are read at the moment they matter, so they apply without a restart.
  static NSSet<NSString *> *liveKeys;
  static dispatch_once_t once;
  dispatch_once(&once, ^{
    liveKeys = [NSSet setWithArray:@[ kDeletionBanner, kShowPeerInfo, kForwardDropAuthor, kConfirmCalls, kProfileChangesLog, kLeadDiagnostics,
                                      kAntiRevokePrivate, kAntiRevokeGroups, kAntiRevokeChannels,
                                      kDeletionBannerPrivate, kDeletionBannerGroups, kDeletionBannerChannels ]];
  });
  if (![liveKeys containsObject:key]) sLeadNeedsRestart = YES;
  [[NSNotificationCenter defaultCenter] postNotificationName:LeadSettingsDidChangeNotification object:key];
}

UIWindow *LeadMainWindow(void) {
  UIWindow *fallback = nil;
  for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
    if (![scene isKindOfClass:[UIWindowScene class]]) continue;
    BOOL active = scene.activationState == UISceneActivationStateForegroundActive;
    for (UIWindow *window in ((UIWindowScene *)scene).windows) {
      if (window.hidden || window.alpha <= 0 || !window.rootViewController) continue;
      if (window.isKeyWindow) return window;
      if (window.windowLevel == UIWindowLevelNormal && (!fallback || (active && fallback.windowScene.activationState != UISceneActivationStateForegroundActive))) {
        fallback = window;
      }
    }
  }
  if (fallback) return fallback;
#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wdeprecated-declarations"
  return UIApplication.sharedApplication.keyWindow;
#pragma clang diagnostic pop
}

UIViewController *LeadTopPresenter(void) {
  UIViewController *top = LeadMainWindow().rootViewController;
  // A controller on its way out can't present; stop at the one below it.
  while (top.presentedViewController && !top.presentedViewController.isBeingDismissed) {
    top = top.presentedViewController;
  }
  return top;
}

void LeadNotifySettingsChanged(void) {
  sLeadNeedsRestart = YES;
  [[NSNotificationCenter defaultCenter] postNotificationName:LeadSettingsDidChangeNotification object:nil];
}

BOOL LeadNeedsRestart(void) {
  return sLeadNeedsRestart;
}

void LeadRestartTelegram(void) {
  [[UIApplication sharedApplication] performSelector:@selector(suspend)];
  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
    exit(0);
  });
}

void LeadAnimateCellIn(UITableViewCell *cell, NSInteger order) {
  cell.alpha = 0.0;
  cell.transform = CGAffineTransformMakeTranslation(0, 14);
  [UIView animateWithDuration:0.55
                        delay:0.025 * MIN(order, 14)
       usingSpringWithDamping:0.86
        initialSpringVelocity:0.2
                      options:UIViewAnimationOptionAllowUserInteraction
                   animations:^{
                     cell.alpha = 1.0;
                     cell.transform = CGAffineTransformIdentity;
                   }
                   completion:nil];
}

#pragma mark - Logo

static CGPathRef LeadCreateLogoPath(CGRect r) {
  // Right triangle with a vertical left edge, rounded like the app icon:
  // soft top, wide bottom-left, tight bottom-right.
  CGPoint top = CGPointMake(CGRectGetMinX(r), CGRectGetMinY(r));
  CGPoint bottomLeft = CGPointMake(CGRectGetMinX(r), CGRectGetMaxY(r));
  CGPoint bottomRight = CGPointMake(CGRectGetMaxX(r), CGRectGetMaxY(r));
  CGFloat w = r.size.width;
  CGMutablePathRef path = CGPathCreateMutable();
  CGPathMoveToPoint(path, NULL, top.x, (top.y + bottomLeft.y) / 2.0);
  CGPathAddArcToPoint(path, NULL, bottomLeft.x, bottomLeft.y, bottomRight.x, bottomRight.y, w * 0.20);
  CGPathAddArcToPoint(path, NULL, bottomRight.x, bottomRight.y, top.x, top.y, w * 0.07);
  CGPathAddArcToPoint(path, NULL, top.x, top.y, bottomLeft.x, bottomLeft.y, w * 0.10);
  CGPathCloseSubpath(path);
  return path;
}

@implementation LeadLogoView {
  CAGradientLayer *_gradient;
  CAShapeLayer *_mask;
  CAShapeLayer *_stroke;
}

- (instancetype)initWithFrame:(CGRect)frame {
  self = [super initWithFrame:frame];
  if (self) {
    _gradient = [CAGradientLayer layer];
    _gradient.startPoint = CGPointMake(0.3, 0.0);
    _gradient.endPoint = CGPointMake(0.6, 1.0);
    _mask = [CAShapeLayer layer];
    _gradient.mask = _mask;
    [self.layer addSublayer:_gradient];

    _stroke = [CAShapeLayer layer];
    _stroke.fillColor = UIColor.clearColor.CGColor;
    _stroke.lineWidth = 1.5;
    _stroke.lineJoin = kCALineJoinRound;
    _stroke.lineCap = kCALineCapRound;
    _stroke.strokeEnd = 0.0;
    [self.layer addSublayer:_stroke];
    [self updateColors];
  }
  return self;
}

- (void)layoutSubviews {
  [super layoutSubviews];
  CGFloat side = MIN(self.bounds.size.width, self.bounds.size.height);
  // The mark's visual mass sits low-left; nudge it so it reads centered.
  CGRect box = CGRectMake((self.bounds.size.width - side * 0.78) / 2.0 - side * 0.04,
                          (self.bounds.size.height - side * 0.80) / 2.0,
                          side * 0.78, side * 0.80);
  CGPathRef path = LeadCreateLogoPath(box);
  _gradient.frame = self.bounds;
  _mask.frame = self.bounds;
  _stroke.frame = self.bounds;
  _mask.path = path;
  _stroke.path = path;
  CGPathRelease(path);
}

- (void)updateColors {
  BOOL dark = self.traitCollection.userInterfaceStyle == UIUserInterfaceStyleDark;
  UIColor *top = dark ? [UIColor colorWithWhite:0.93 alpha:1] : [UIColor colorWithWhite:0.74 alpha:1];
  UIColor *bottom = dark ? [UIColor colorWithWhite:0.52 alpha:1] : [UIColor colorWithWhite:0.24 alpha:1];
  _gradient.colors = @[ (id)top.CGColor, (id)bottom.CGColor ];
  _stroke.strokeColor = [UIColor.labelColor resolvedColorWithTraitCollection:self.traitCollection].CGColor;
}

- (void)traitCollectionDidChange:(UITraitCollection *)previous {
  [super traitCollectionDidChange:previous];
  [self updateColors];
}

- (void)playIntro {
  [self layoutIfNeeded];
  // Outline draws itself, the gradient fills in behind it, then the outline leaves.
  CABasicAnimation *draw = [CABasicAnimation animationWithKeyPath:@"strokeEnd"];
  draw.fromValue = @0;
  draw.toValue = @1;
  draw.duration = 0.65;
  draw.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut];

  CABasicAnimation *fadeStroke = [CABasicAnimation animationWithKeyPath:@"opacity"];
  fadeStroke.fromValue = @1;
  fadeStroke.toValue = @0;
  fadeStroke.beginTime = 0.75;
  fadeStroke.duration = 0.35;
  fadeStroke.fillMode = kCAFillModeBoth;

  CAAnimationGroup *strokeGroup = [CAAnimationGroup animation];
  strokeGroup.animations = @[ draw, fadeStroke ];
  strokeGroup.duration = 1.1;
  _stroke.strokeEnd = 1.0;
  _stroke.opacity = 0.0;
  [_stroke addAnimation:strokeGroup forKey:@"intro"];

  CABasicAnimation *fill = [CABasicAnimation animationWithKeyPath:@"opacity"];
  fill.fromValue = @0;
  fill.toValue = @1;
  fill.beginTime = CACurrentMediaTime() + 0.35;
  fill.duration = 0.55;
  fill.fillMode = kCAFillModeBackwards;
  fill.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
  [_gradient addAnimation:fill forKey:@"intro"];

  self.transform = CGAffineTransformMakeScale(0.88, 0.88);
  [UIView animateWithDuration:0.9 delay:0.1 usingSpringWithDamping:0.62 initialSpringVelocity:0.3 options:0 animations:^{
    self.transform = CGAffineTransformIdentity;
  } completion:nil];
}

@end

#pragma mark - Icon tile

@implementation LeadIconTile {
  UIImageView *_imageView;
  UILabel *_textLabel;
  BOOL _active;
  BOOL _templateImage;
}

- (instancetype)initWithFrame:(CGRect)frame {
  self = [super initWithFrame:frame];
  if (self) {
    _side = 30;
    self.layer.cornerCurve = kCACornerCurveContinuous;
    self.clipsToBounds = YES;
    _imageView = [UIImageView new];
    _imageView.contentMode = UIViewContentModeCenter;
    _imageView.translatesAutoresizingMaskIntoConstraints = NO;
    [self addSubview:_imageView];
    _textLabel = [UILabel new];
    _textLabel.textAlignment = NSTextAlignmentCenter;
    _textLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self addSubview:_textLabel];
    [NSLayoutConstraint activateConstraints:@[
      [_imageView.centerXAnchor constraintEqualToAnchor:self.centerXAnchor],
      [_imageView.centerYAnchor constraintEqualToAnchor:self.centerYAnchor],
      [_imageView.widthAnchor constraintEqualToAnchor:self.widthAnchor],
      [_imageView.heightAnchor constraintEqualToAnchor:self.heightAnchor],
      [_textLabel.centerXAnchor constraintEqualToAnchor:self.centerXAnchor],
      [_textLabel.centerYAnchor constraintEqualToAnchor:self.centerYAnchor],
    ]];
    [self applyColors];
  }
  return self;
}

- (void)layoutSubviews {
  [super layoutSubviews];
  self.layer.cornerRadius = self.bounds.size.width * 0.28;
}

- (void)setSymbol:(NSString *)symbol {
  UIImageSymbolConfiguration *config =
      [UIImageSymbolConfiguration configurationWithPointSize:self.side * 0.46 weight:UIImageSymbolWeightMedium];
  _imageView.image = symbol.length ? [UIImage systemImageNamed:symbol withConfiguration:config] : nil;
  _imageView.contentMode = UIViewContentModeCenter;
  _templateImage = YES;
  _textLabel.text = nil;
  [self applyColors];
}

- (void)setText:(NSString *)text {
  _imageView.image = nil;
  _textLabel.text = text;
  _textLabel.font = LeadRoundedFont(self.side * 0.46, UIFontWeightSemibold);
  _templateImage = YES;
  [self applyColors];
}

- (void)setImage:(UIImage *)image {
  _textLabel.text = nil;
  _imageView.image = image;
  _imageView.contentMode = UIViewContentModeScaleAspectFill;
  _templateImage = NO;
  [self applyColors];
}

- (void)setTemplateImage:(UIImage *)image {
  _textLabel.text = nil;
  // Same optical size as the SF Symbols in the other tiles.
  CGFloat points = MAX(self.side, 20) * 0.6;
  _imageView.image = image.CGImage ? [[UIImage imageWithCGImage:image.CGImage scale:image.size.width * image.scale / points orientation:UIImageOrientationUp]
                                         imageWithRenderingMode:UIImageRenderingModeAlwaysTemplate] : nil;
  _imageView.contentMode = UIViewContentModeCenter;
  _templateImage = YES;
  [self applyColors];
}

- (void)applyColors {
  if (!_templateImage) {
    self.backgroundColor = UIColor.tertiarySystemFillColor;
    return;
  }
  self.backgroundColor = _active ? UIColor.labelColor : UIColor.tertiarySystemFillColor;
  UIColor *ink = _active ? UIColor.systemBackgroundColor : UIColor.labelColor;
  _imageView.tintColor = ink;
  _textLabel.textColor = ink;
}

- (void)setActive:(BOOL)active animated:(BOOL)animated {
  if (_active == active && animated) return;
  _active = active;
  if (!animated) {
    [self applyColors];
    return;
  }
  [UIView transitionWithView:self duration:0.22 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
    [self applyColors];
  } completion:nil];
  self.transform = CGAffineTransformMakeScale(0.86, 0.86);
  LeadSpring(0.5, 0.5, ^{ self.transform = CGAffineTransformIdentity; }, nil);
}

@end

#pragma mark - Cells

@implementation LeadCell {
  UIStackView *_textStack;
  UIView *_valueAccessory;
  UIImageView *_chevron;
  NSLayoutConstraint *_tileSize[2];
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
  self = [super initWithStyle:UITableViewCellStyleDefault reuseIdentifier:reuseIdentifier];
  if (self) {
    UIView *selected = [UIView new];
    selected.backgroundColor = UIColor.tertiarySystemFillColor;
    self.selectedBackgroundView = selected;

    _tile = [LeadIconTile new];
    _tile.translatesAutoresizingMaskIntoConstraints = NO;
    [self.contentView addSubview:_tile];

    _titleLabel = [UILabel new];
    _titleLabel.font = LeadFont(16, UIFontWeightRegular);
    _titleLabel.textColor = UIColor.labelColor;
    _titleLabel.numberOfLines = 0;
    _subtitleLabel = [UILabel new];
    _subtitleLabel.font = LeadFont(13, UIFontWeightRegular);
    _subtitleLabel.textColor = UIColor.secondaryLabelColor;
    _subtitleLabel.numberOfLines = 0;
    _textStack = [[UIStackView alloc] initWithArrangedSubviews:@[ _titleLabel, _subtitleLabel ]];
    _textStack.axis = UILayoutConstraintAxisVertical;
    _textStack.spacing = 2;
    _textStack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.contentView addSubview:_textStack];

    _toggle = [UISwitch new];
    [_toggle addTarget:self action:@selector(toggleChanged) forControlEvents:UIControlEventValueChanged];

    _valueLabel = [UILabel new];
    _valueLabel.font = LeadFont(15, UIFontWeightRegular);
    _valueLabel.textColor = UIColor.secondaryLabelColor;
    _valueLabel.textAlignment = NSTextAlignmentRight;
    _chevron = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"chevron.right"
                                                           withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:13 weight:UIImageSymbolWeightSemibold]]];
    _chevron.tintColor = UIColor.tertiaryLabelColor;
    UIStackView *valueStack = [[UIStackView alloc] initWithArrangedSubviews:@[ _valueLabel, _chevron ]];
    valueStack.spacing = 8;
    valueStack.alignment = UIStackViewAlignmentCenter;
    _valueAccessory = valueStack;

    _tileSize[0] = [_tile.widthAnchor constraintEqualToConstant:30];
    _tileSize[1] = [_tile.heightAnchor constraintEqualToConstant:30];
    [NSLayoutConstraint activateConstraints:@[
      _tileSize[0], _tileSize[1],
      [_tile.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:16],
      [_tile.centerYAnchor constraintEqualToAnchor:self.contentView.centerYAnchor],
      [_textStack.leadingAnchor constraintEqualToAnchor:_tile.trailingAnchor constant:14],
      [_textStack.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-8],
      [_textStack.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:11],
      [_textStack.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-11],
      [self.contentView.heightAnchor constraintGreaterThanOrEqualToConstant:52],
    ]];
    self.separatorInset = UIEdgeInsetsMake(0, 60, 0, 0);
  }
  return self;
}

- (void)prepareForReuse {
  [super prepareForReuse];
  self.onToggle = nil;
  self.accessoryView = nil;
  self.alpha = 1.0;
  self.transform = CGAffineTransformIdentity;
  [self setDestructive:NO];
}

- (void)configureTitle:(NSString *)title subtitle:(NSString *)subtitle symbol:(NSString *)symbol {
  _titleLabel.text = title;
  _subtitleLabel.text = subtitle;
  _subtitleLabel.hidden = subtitle.length == 0;
  if (symbol.length) [_tile setSymbol:symbol];
  [_tile setActive:NO animated:NO];
}

- (void)showToggle:(BOOL)on {
  _toggle.on = on;
  self.accessoryView = _toggle;
  self.selectionStyle = UITableViewCellSelectionStyleNone;
  [_tile setActive:on animated:NO];
}

- (void)showValue:(NSString *)value chevron:(BOOL)chevron {
  _valueLabel.text = value;
  _valueLabel.hidden = value.length == 0;
  _chevron.hidden = !chevron;
  [_valueAccessory setNeedsLayout];
  CGSize size = [_valueAccessory systemLayoutSizeFittingSize:UILayoutFittingCompressedSize];
  // Only the size changes; the cell owns the position. Re-assigning the same
  // accessory doesn't trigger a layout pass on its own.
  CGRect frame = _valueAccessory.frame;
  frame.size = CGSizeMake(MIN(size.width, 180), MAX(size.height, 22));
  _valueAccessory.frame = frame;
  self.accessoryView = (value.length || chevron) ? _valueAccessory : nil;
  self.selectionStyle = UITableViewCellSelectionStyleDefault;
  [self setNeedsLayout];
}

- (void)setDestructive:(BOOL)destructive {
  _titleLabel.textColor = destructive ? UIColor.systemRedColor : UIColor.labelColor;
}

- (void)toggleChanged {
  LeadSelectionHaptic();
  [_tile setActive:_toggle.on animated:YES];
  if (self.onToggle) self.onToggle(_toggle.on);
}

- (void)setHighlighted:(BOOL)highlighted animated:(BOOL)animated {
  [super setHighlighted:highlighted animated:animated];
  if (self.selectionStyle == UITableViewCellSelectionStyleNone) return;
  LeadSpring(0.35, 0.6, ^{
    self->_tile.transform = highlighted ? CGAffineTransformMakeScale(0.88, 0.88) : CGAffineTransformIdentity;
  }, nil);
}

@end

@implementation LeadHeroCell {
  LeadIconTile *_tile;
  UILabel *_titleLabel;
  UILabel *_statusLabel;
  CAShapeLayer *_pulse;
  BOOL _on;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
  self = [super initWithStyle:UITableViewCellStyleDefault reuseIdentifier:reuseIdentifier];
  if (self) {
    UIView *selected = [UIView new];
    selected.backgroundColor = UIColor.tertiarySystemFillColor;
    self.selectedBackgroundView = selected;

    _tile = [LeadIconTile new];
    _tile.side = 48;
    _tile.translatesAutoresizingMaskIntoConstraints = NO;
    [_tile setSymbol:@"eye.slash"];
    [self.contentView addSubview:_tile];

    _titleLabel = [UILabel new];
    _titleLabel.font = LeadRoundedFont(20, UIFontWeightSemibold);
    _statusLabel = [UILabel new];
    _statusLabel.font = LeadFont(14, UIFontWeightRegular);
    _statusLabel.textColor = UIColor.secondaryLabelColor;
    _statusLabel.numberOfLines = 2;
    UIStackView *stack = [[UIStackView alloc] initWithArrangedSubviews:@[ _titleLabel, _statusLabel ]];
    stack.axis = UILayoutConstraintAxisVertical;
    stack.spacing = 3;
    stack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.contentView addSubview:stack];

    _toggle = [UISwitch new];
    [_toggle addTarget:self action:@selector(toggleChanged) forControlEvents:UIControlEventValueChanged];
    self.accessoryView = _toggle;

    _pulse = [CAShapeLayer layer];
    _pulse.fillColor = UIColor.clearColor.CGColor;
    _pulse.lineWidth = 2;
    _pulse.opacity = 0;
    [self.contentView.layer insertSublayer:_pulse below:_tile.layer];

    [NSLayoutConstraint activateConstraints:@[
      [_tile.widthAnchor constraintEqualToConstant:48],
      [_tile.heightAnchor constraintEqualToConstant:48],
      [_tile.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:16],
      [_tile.centerYAnchor constraintEqualToAnchor:self.contentView.centerYAnchor],
      [stack.leadingAnchor constraintEqualToAnchor:_tile.trailingAnchor constant:14],
      [stack.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-8],
      [stack.topAnchor constraintEqualToAnchor:self.contentView.topAnchor constant:18],
      [stack.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-18],
    ]];
    self.separatorInset = UIEdgeInsetsMake(0, 78, 0, 0);
  }
  return self;
}

- (void)configureTitle:(NSString *)title status:(NSString *)status on:(BOOL)on animated:(BOOL)animated {
  _titleLabel.text = title;
  if (animated && ![_statusLabel.text isEqualToString:status]) {
    [UIView transitionWithView:_statusLabel duration:0.2 options:UIViewAnimationOptionTransitionCrossDissolve animations:^{
      self->_statusLabel.text = status;
    } completion:nil];
  } else {
    _statusLabel.text = status;
  }
  [_toggle setOn:on animated:animated];
  [_tile setActive:on animated:animated];
  if (animated && on && !_on) [self playPulse];
  _on = on;
}

- (void)playPulse {
  [self layoutIfNeeded];
  CGRect frame = _tile.frame;
  _pulse.strokeColor = [UIColor.labelColor resolvedColorWithTraitCollection:self.traitCollection].CGColor;
  _pulse.path = [UIBezierPath bezierPathWithRoundedRect:frame cornerRadius:frame.size.width * 0.28].CGPath;
  _pulse.frame = self.contentView.bounds;
  CGPoint center = CGPointMake(CGRectGetMidX(frame), CGRectGetMidY(frame));
  _pulse.anchorPoint = CGPointMake(center.x / MAX(self.contentView.bounds.size.width, 1),
                                   center.y / MAX(self.contentView.bounds.size.height, 1));
  _pulse.position = center;

  CABasicAnimation *scale = [CABasicAnimation animationWithKeyPath:@"transform.scale"];
  scale.fromValue = @1.0;
  scale.toValue = @1.45;
  CABasicAnimation *fade = [CABasicAnimation animationWithKeyPath:@"opacity"];
  fade.fromValue = @0.35;
  fade.toValue = @0.0;
  CAAnimationGroup *group = [CAAnimationGroup animation];
  group.animations = @[ scale, fade ];
  group.duration = 0.7;
  group.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
  [_pulse addAnimation:group forKey:@"pulse"];
}

- (void)toggleChanged {
  LeadImpactHaptic(UIImpactFeedbackStyleMedium);
  if (self.onToggle) self.onToggle(_toggle.on);
}

- (void)setHighlighted:(BOOL)highlighted animated:(BOOL)animated {
  [super setHighlighted:highlighted animated:animated];
  LeadSpring(0.35, 0.6, ^{
    self->_tile.transform = highlighted ? CGAffineTransformMakeScale(0.9, 0.9) : CGAffineTransformIdentity;
  }, nil);
}

@end

@implementation LeadSectionHeader

- (instancetype)initWithReuseIdentifier:(NSString *)reuseIdentifier {
  self = [super initWithReuseIdentifier:reuseIdentifier];
  if (self) {
    _label = [UILabel new];
    _label.font = LeadFont(13, UIFontWeightSemibold);
    _label.textColor = UIColor.secondaryLabelColor;
    _label.translatesAutoresizingMaskIntoConstraints = NO;
    [self.contentView addSubview:_label];
    _actionButton = [UIButton buttonWithType:UIButtonTypeSystem];
    _actionButton.titleLabel.font = LeadFont(13, UIFontWeightSemibold);
    _actionButton.tintColor = UIColor.labelColor;
    _actionButton.translatesAutoresizingMaskIntoConstraints = NO;
    [_actionButton addTarget:self action:@selector(actionTapped) forControlEvents:UIControlEventTouchUpInside];
    [self.contentView addSubview:_actionButton];
    UILayoutGuide *margins = self.contentView.layoutMarginsGuide;
    [NSLayoutConstraint activateConstraints:@[
      [_label.leadingAnchor constraintEqualToAnchor:margins.leadingAnchor],
      [_label.bottomAnchor constraintEqualToAnchor:self.contentView.bottomAnchor constant:-7],
      [_label.topAnchor constraintGreaterThanOrEqualToAnchor:self.contentView.topAnchor constant:14],
      [_actionButton.trailingAnchor constraintEqualToAnchor:margins.trailingAnchor],
      [_actionButton.centerYAnchor constraintEqualToAnchor:_label.centerYAnchor],
      [_label.trailingAnchor constraintLessThanOrEqualToAnchor:_actionButton.leadingAnchor constant:-8],
    ]];
  }
  return self;
}

- (void)prepareForReuse {
  [super prepareForReuse];
  self.onAction = nil;
  _actionButton.hidden = YES;
}

- (void)actionTapped {
  LeadSelectionHaptic();
  if (self.onAction) self.onAction();
}

@end

#pragma mark - Banner

// The shape a banner grows out of and shrinks back into. Height and place are the same on
// every Island phone; the width is not: 126 pt up to the 17 Pro, 95 pt on the 18 Pro, and
// the two can't be told apart by screen or safe area. The narrowest one is used: it covers
// the 18 Pro's Island exactly and hides inside a wider one, so nothing sticks out anywhere.
static const CGFloat kLeadIslandWidth = 95;
static const CGFloat kLeadIslandHeight = 37;

@interface LeadBannerView : UIControl
@property (nonatomic, copy) void (^tapHandler)(void);
@property (nonatomic, copy) void (^longPressHandler)(UIView *banner);
@property (nonatomic, assign) NSTimeInterval duration;
@property (nonatomic, assign) BOOL island;
@property (nonatomic, assign, readonly) BOOL dismissing;
- (void)setTitle:(NSString *)title detail:(NSString *)detail symbol:(NSString *)symbol tint:(UIColor *)tint;
- (void)presentInWindow:(UIWindow *)window host:(UIWindow *)host;
- (void)morphToTitle:(NSString *)title detail:(NSString *)detail symbol:(NSString *)symbol tint:(UIColor *)tint;
- (void)scheduleDismiss;
- (void)dismiss;
@end

static LeadBannerView *sLeadBanner;

// Telegram's window answers hit tests only for its own views (Display's Window1.hitTest:
// presentation contexts, the edit menu, its root), so a banner added to it never saw a
// touch: taps, swipes and long presses went to the chat underneath. The banner gets a
// window of its own instead, one that lets every touch outside the banner through and
// never becomes key, so the keyboard and focus stay in Telegram.
@interface LeadBannerWindow : UIWindow
@end

@implementation LeadBannerWindow

- (UIView *)hitTest:(CGPoint)point withEvent:(UIEvent *)event {
  UIView *hit = [super hitTest:point withEvent:event];
  return hit == self || hit == self.rootViewController.view ? nil : hit;
}

- (BOOL)canBecomeKeyWindow {
  return NO;
}

@end

// Root of the banner window. It needs one to follow rotation; status bar and orientation
// questions go to the app's own window, so the banner window changes neither.
@interface LeadBannerRootController : UIViewController
@property (nonatomic, weak) UIWindow *host;
@end

@implementation LeadBannerRootController

- (UIViewController *)statusBarSource {
  UIViewController *controller = self.host.rootViewController;
  while (controller.presentedViewController && !controller.presentedViewController.isBeingDismissed) {
    controller = controller.presentedViewController;
  }
  while (controller.childViewControllerForStatusBarStyle) controller = controller.childViewControllerForStatusBarStyle;
  return controller;
}

- (UIStatusBarStyle)preferredStatusBarStyle {
  return self.statusBarSource ? self.statusBarSource.preferredStatusBarStyle : UIStatusBarStyleDefault;
}

- (BOOL)prefersStatusBarHidden {
  return self.statusBarSource.prefersStatusBarHidden;
}

// Telegram hides the home indicator and defers edge gestures in some screens (camera,
// media); a window on top would otherwise decide both while a banner is up.
- (BOOL)prefersHomeIndicatorAutoHidden {
  return self.statusBarSource.prefersHomeIndicatorAutoHidden;
}

- (UIRectEdge)preferredScreenEdgesDeferringSystemGestures {
  return self.statusBarSource.preferredScreenEdgesDeferringSystemGestures;
}

- (UIInterfaceOrientationMask)supportedInterfaceOrientations {
  UIViewController *root = self.host.rootViewController;
  return root ? root.supportedInterfaceOrientations : UIInterfaceOrientationMaskAll;
}

- (BOOL)shouldAutorotate {
  UIViewController *root = self.host.rootViewController;
  return root ? root.shouldAutorotate : YES;
}

@end

static LeadBannerWindow *sLeadBannerWindow;

static UIWindow *LeadBannerWindowFor(UIWindow *host) {
  if (!host.windowScene) return host;
  if (sLeadBannerWindow.windowScene != host.windowScene) {
    sLeadBannerWindow.hidden = YES;
    LeadBannerWindow *window = [[LeadBannerWindow alloc] initWithWindowScene:host.windowScene];
    window.windowLevel = UIWindowLevelAlert + 1;
    window.backgroundColor = UIColor.clearColor;
    LeadBannerRootController *root = [LeadBannerRootController new];
    root.view.backgroundColor = UIColor.clearColor;
    window.rootViewController = root;
    sLeadBannerWindow = window;
  }
  ((LeadBannerRootController *)sLeadBannerWindow.rootViewController).host = host;
  sLeadBannerWindow.hidden = NO;
  return sLeadBannerWindow;
}

// Black like the Island; on a dark screen a shade lighter, or it would vanish into it.
static UIColor *LeadBannerSurface(void) {
  return [UIColor colorWithDynamicProvider:^UIColor *(UITraitCollection *traits) {
    return traits.userInterfaceStyle == UIUserInterfaceStyleDark ? [UIColor colorWithWhite:0.135 alpha:1] : [UIColor colorWithWhite:0.02 alpha:1];
  }];
}

@implementation LeadBannerView {
  UIView *_surface;
  UIStackView *_content;
  UIView *_badge;
  UIImageView *_icon;
  UILabel *_titleLabel;
  UILabel *_detailLabel;
  NSArray<NSLayoutConstraint *> *_islandConstraints;
  NSLayoutConstraint *_top;
  CGFloat _restTop;
  CGFloat _islandTop;
  NSUInteger _generation;
  BOOL _touching;
  BOOL _panning;
}

- (instancetype)init {
  if (!(self = [super initWithFrame:CGRectZero])) return nil;
  self.translatesAutoresizingMaskIntoConstraints = NO;
  self.layer.shadowColor = UIColor.blackColor.CGColor;
  self.layer.shadowOffset = CGSizeMake(0, 10);
  self.layer.shadowRadius = 22;
  self.layer.shadowOpacity = 0;

  _surface = [UIView new];
  _surface.translatesAutoresizingMaskIntoConstraints = NO;
  _surface.userInteractionEnabled = NO;
  _surface.backgroundColor = LeadBannerSurface();
  _surface.layer.cornerCurve = kCACornerCurveContinuous;
  _surface.layer.borderWidth = 1.0 / UIScreen.mainScreen.scale;
  _surface.layer.borderColor = [UIColor colorWithWhite:1 alpha:0.09].CGColor;
  _surface.clipsToBounds = YES;
  [self addSubview:_surface];

  _badge = [UIView new];
  _badge.translatesAutoresizingMaskIntoConstraints = NO;
  _badge.layer.cornerRadius = 15;
  _icon = [UIImageView new];
  _icon.translatesAutoresizingMaskIntoConstraints = NO;
  _icon.contentMode = UIViewContentModeCenter;
  [_badge addSubview:_icon];

  _titleLabel = [UILabel new];
  _titleLabel.font = LeadFont(15, UIFontWeightSemibold);
  _titleLabel.textColor = UIColor.whiteColor;
  _detailLabel = [UILabel new];
  _detailLabel.font = LeadFont(13, UIFontWeightRegular);
  _detailLabel.textColor = [UIColor colorWithWhite:1 alpha:0.6];
  for (UILabel *label in @[ _titleLabel, _detailLabel ]) {
    label.lineBreakMode = NSLineBreakByTruncatingTail;
    [label setContentCompressionResistancePriority:UILayoutPriorityDefaultHigh - 1 forAxis:UILayoutConstraintAxisHorizontal];
  }
  UIStackView *texts = [[UIStackView alloc] initWithArrangedSubviews:@[ _titleLabel, _detailLabel ]];
  texts.axis = UILayoutConstraintAxisVertical;
  texts.spacing = 1;
  _content = [[UIStackView alloc] initWithArrangedSubviews:@[ _badge, texts ]];
  _content.translatesAutoresizingMaskIntoConstraints = NO;
  _content.spacing = 10;
  _content.alignment = UIStackViewAlignmentCenter;
  _content.userInteractionEnabled = NO;
  [_surface addSubview:_content];

  // Content decides the size (999), so the Island size (1000) can take over while
  // the banner grows out of it and shrinks back.
  NSLayoutConstraint *leading = [_content.leadingAnchor constraintEqualToAnchor:self.leadingAnchor constant:9];
  NSLayoutConstraint *trailing = [self.trailingAnchor constraintEqualToAnchor:_content.trailingAnchor constant:18];
  NSLayoutConstraint *height = [self.heightAnchor constraintEqualToAnchor:_content.heightAnchor constant:18];
  for (NSLayoutConstraint *constraint in @[ leading, trailing, height ]) constraint.priority = 999;
  [NSLayoutConstraint activateConstraints:@[
    [_surface.leadingAnchor constraintEqualToAnchor:self.leadingAnchor],
    [_surface.trailingAnchor constraintEqualToAnchor:self.trailingAnchor],
    [_surface.topAnchor constraintEqualToAnchor:self.topAnchor],
    [_surface.bottomAnchor constraintEqualToAnchor:self.bottomAnchor],
    [_badge.widthAnchor constraintEqualToConstant:30],
    [_badge.heightAnchor constraintEqualToConstant:30],
    [_icon.centerXAnchor constraintEqualToAnchor:_badge.centerXAnchor],
    [_icon.centerYAnchor constraintEqualToAnchor:_badge.centerYAnchor],
    [_content.centerYAnchor constraintEqualToAnchor:self.centerYAnchor],
    leading, trailing, height,
  ]];
  _islandConstraints = @[ [self.widthAnchor constraintEqualToConstant:kLeadIslandWidth],
                          [self.heightAnchor constraintEqualToConstant:kLeadIslandHeight] ];

  self.isAccessibilityElement = YES;
  self.accessibilityTraits = UIAccessibilityTraitButton;
  [self addTarget:self action:@selector(pressDown) forControlEvents:UIControlEventTouchDown | UIControlEventTouchDragEnter];
  [self addTarget:self action:@selector(pressUp) forControlEvents:UIControlEventTouchUpInside | UIControlEventTouchUpOutside | UIControlEventTouchCancel | UIControlEventTouchDragExit];
  [self addTarget:self action:@selector(tapped) forControlEvents:UIControlEventTouchUpInside];
  [self addGestureRecognizer:[[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(panned:)]];
  UILongPressGestureRecognizer *press = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(longPressed:)];
  press.minimumPressDuration = 0.45;
  [self addGestureRecognizer:press];
  return self;
}

- (void)layoutSubviews {
  [super layoutSubviews];
  CGFloat radius = MIN(CGRectGetHeight(self.bounds) / 2, 26);
  _surface.layer.cornerRadius = radius;
  self.layer.shadowPath = [UIBezierPath bezierPathWithRoundedRect:self.bounds cornerRadius:radius].CGPath;
}

- (void)setTitle:(NSString *)title detail:(NSString *)detail symbol:(NSString *)symbol tint:(UIColor *)tint {
  UIColor *color = tint ?: UIColor.whiteColor;
  _titleLabel.text = title;
  _detailLabel.text = detail;
  _detailLabel.hidden = detail.length == 0;
  UIImage *image = [UIImage systemImageNamed:symbol ?: @"checkmark"
                           withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:13 weight:UIImageSymbolWeightBold]];
  _icon.image = image ?: [UIImage systemImageNamed:@"bell.fill"];
  _icon.tintColor = color;
  _badge.backgroundColor = [color colorWithAlphaComponent:tint ? 0.22 : 0.14];
  self.accessibilityLabel = detail.length ? [NSString stringWithFormat:@"%@, %@", title, detail] : title;
}

// Where the Island is: 48 pt above the bottom of the top safe area on every phone
// that has one (59 → 11, 62 → 14). The system status bar is drawn above apps, so the
// banner can't sit on the Island itself: it drops out of it to just below the status bar.
static BOOL LeadWindowHasIsland(UIWindow *window) {
  return UIDevice.currentDevice.userInterfaceIdiom == UIUserInterfaceIdiomPhone && window.safeAreaInsets.top >= 54
      && CGRectGetWidth(window.bounds) < CGRectGetHeight(window.bounds);
}

// Island state: Island size and place, black like it; the content is hidden by then.
- (void)setIslandState:(BOOL)island {
  if (island) {
    [NSLayoutConstraint activateConstraints:_islandConstraints];
  } else {
    [NSLayoutConstraint deactivateConstraints:_islandConstraints];
  }
  _top.constant = island ? _islandTop : _restTop;
  _surface.backgroundColor = island ? UIColor.blackColor : LeadBannerSurface();
  _surface.layer.borderColor = [UIColor colorWithWhite:1 alpha:island ? 0 : 0.09].CGColor;
}

// window: where the banner goes; host: the app window whose geometry it follows.
- (void)presentInWindow:(UIWindow *)window host:(UIWindow *)host {
  self.island = LeadWindowHasIsland(host);
  CGFloat safeTop = host.safeAreaInsets.top;
  _islandTop = safeTop - 48;
  _restTop = self.island ? safeTop + 2 : MAX(safeTop, 8) + 4;
  [window addSubview:self];
  _top = [self.topAnchor constraintEqualToAnchor:window.topAnchor constant:_restTop];
  [NSLayoutConstraint activateConstraints:@[
    [self.centerXAnchor constraintEqualToAnchor:window.centerXAnchor],
    _top,
    [self.widthAnchor constraintLessThanOrEqualToAnchor:window.widthAnchor constant:-24],
  ]];
  _content.alpha = 0;
  _content.transform = CGAffineTransformMakeScale(0.9, 0.9);
  if (self.island) {
    [self setIslandState:YES];
    [window layoutIfNeeded];
    LeadSpring(0.66, 0.74, ^{
      [self setIslandState:NO];
      [window layoutIfNeeded];
    }, nil);
  } else {
    [window layoutIfNeeded];
    self.alpha = 0;
    self.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(0, -30), 0.82, 0.82);
    LeadSpring(0.6, 0.72, ^{
      self.alpha = 1;
      self.transform = CGAffineTransformIdentity;
    }, nil);
  }
  [UIView animateWithDuration:0.32 delay:0.16 options:UIViewAnimationOptionCurveEaseOut | UIViewAnimationOptionAllowUserInteraction animations:^{
    self->_content.alpha = 1;
    self->_content.transform = CGAffineTransformIdentity;
  } completion:nil];
  [self animateShadowTo:0.3 duration:0.5];
  LeadImpactHaptic(UIImpactFeedbackStyleSoft);
  UIAccessibilityPostNotification(UIAccessibilityAnnouncementNotification, self.accessibilityLabel);
}

- (void)animateShadowTo:(float)opacity duration:(CFTimeInterval)duration {
  CABasicAnimation *fade = [CABasicAnimation animationWithKeyPath:@"shadowOpacity"];
  fade.fromValue = @(self.layer.presentationLayer.shadowOpacity);
  fade.toValue = @(opacity);
  fade.duration = duration;
  self.layer.shadowOpacity = opacity;
  [self.layer addAnimation:fade forKey:@"shadow"];
}

// A new notice while this one is up: the text crossfades, the capsule follows the new
// width and gives a small bump.
- (void)morphToTitle:(NSString *)title detail:(NSString *)detail symbol:(NSString *)symbol tint:(UIColor *)tint {
  [UIView transitionWithView:_content duration:0.24 options:UIViewAnimationOptionTransitionCrossDissolve | UIViewAnimationOptionAllowUserInteraction animations:^{
    [self setTitle:title detail:detail symbol:symbol tint:tint];
  } completion:nil];
  LeadSpring(0.5, 0.78, ^{
    [self.superview layoutIfNeeded];
  }, nil);
  [UIView animateWithDuration:0.1 delay:0 options:UIViewAnimationOptionCurveEaseOut | UIViewAnimationOptionAllowUserInteraction animations:^{
    self.transform = CGAffineTransformMakeScale(1.035, 1.035);
  } completion:^(__unused BOOL finished) {
    LeadSpring(0.45, 0.55, ^{
      self.transform = CGAffineTransformIdentity;
    }, nil);
  }];
  LeadImpactHaptic(UIImpactFeedbackStyleSoft);
}

- (void)scheduleDismiss {
  NSUInteger generation = ++_generation;
  dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(self.duration * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
    if (generation == self->_generation && !self->_touching) [self dismiss];
  });
}

- (void)dismiss {
  if (_dismissing) return;
  _dismissing = YES;
  _generation++;
  if (sLeadBanner == self) sLeadBanner = nil;
  [UIView animateWithDuration:0.14 delay:0 options:UIViewAnimationOptionCurveEaseIn | UIViewAnimationOptionBeginFromCurrentState animations:^{
    self->_content.alpha = 0;
    self->_content.transform = CGAffineTransformMakeScale(0.92, 0.92);
  } completion:nil];
  [self animateShadowTo:0 duration:0.25];
  if (self.island) {
    // Back into the Island, from wherever a swipe left it.
    LeadSpring(0.46, 0.88, ^{
      self.transform = CGAffineTransformIdentity;
      [self setIslandState:YES];
      [self.superview layoutIfNeeded];
    }, ^(__unused BOOL finished) {
      [UIView animateWithDuration:0.12 animations:^{
        self.alpha = 0;
      } completion:^(__unused BOOL done) {
        [self leave];
      }];
    });
  } else {
    CGFloat lift = CGRectGetMaxY(self.frame) + 20;
    [UIView animateWithDuration:0.3 delay:0 options:UIViewAnimationOptionCurveEaseIn | UIViewAnimationOptionBeginFromCurrentState animations:^{
      self.alpha = 0;
      self.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(0, -lift * 0.5), 0.9, 0.9);
    } completion:^(__unused BOOL finished) {
      [self leave];
    }];
  }
}

- (void)leave {
  UIWindow *window = self.window;
  [self removeFromSuperview];
  if (![window isKindOfClass:LeadBannerWindow.class]) return;
  // Another banner may still be on its way in or out.
  for (UIView *view in window.subviews) {
    if ([view isKindOfClass:LeadBannerView.class]) return;
  }
  window.hidden = YES;
}

#pragma mark Touches

- (void)pressDown {
  _touching = YES;
  LeadSpring(0.3, 0.7, ^{
    self.transform = CGAffineTransformMakeScale(0.965, 0.965);
  }, nil);
}

- (void)pressUp {
  // A swipe cancels the control's touch; the pan owns the banner until it ends.
  if (_panning) return;
  _touching = NO;
  if (_dismissing) return;
  LeadSpring(0.45, 0.6, ^{
    self.transform = CGAffineTransformIdentity;
  }, nil);
  [self scheduleDismiss];
}

- (void)tapped {
  void (^handler)(void) = self.tapHandler;
  [self dismiss];
  if (handler) handler();
}

- (void)longPressed:(UILongPressGestureRecognizer *)gesture {
  if (gesture.state != UIGestureRecognizerStateBegan || !self.longPressHandler) return;
  LeadImpactHaptic(UIImpactFeedbackStyleMedium);
  _generation++;
  self.longPressHandler(self);
}

// Follows the finger up; down it only stretches a little. Let go high enough or fast
// enough and it leaves, otherwise it springs back.
- (void)panned:(UIPanGestureRecognizer *)pan {
  CGFloat dy = [pan translationInView:self.superview].y;
  switch (pan.state) {
  case UIGestureRecognizerStateBegan:
    _panning = YES;
    _touching = YES;
    _generation++;
    break;
  case UIGestureRecognizerStateChanged: {
    CGFloat y = dy < 0 ? dy : 14 * log1p(dy / 14);
    CGFloat stretch = dy > 0 ? 1 + MIN(dy, 80) / 1600 : 1;
    self.transform = CGAffineTransformScale(CGAffineTransformMakeTranslation(0, y), stretch, stretch);
    break;
  }
  case UIGestureRecognizerStateEnded:
  case UIGestureRecognizerStateCancelled: {
    _panning = NO;
    _touching = NO;
    CGFloat velocity = [pan velocityInView:self.superview].y;
    if (dy < -24 || velocity < -350) {
      [self dismiss];
    } else {
      LeadSpring(0.5, 0.68, ^{
        self.transform = CGAffineTransformIdentity;
      }, nil);
      [self scheduleDismiss];
    }
    break;
  }
  default:
    break;
  }
}

@end

@implementation LeadBanner

+ (void)showTitle:(NSString *)title detail:(NSString *)detail symbol:(NSString *)symbol tint:(UIColor *)tint
         duration:(NSTimeInterval)duration window:(UIWindow *)window
            onTap:(void (^)(void))onTap onLongPress:(void (^)(UIView *banner))onLongPress {
  UIWindow *host = window ?: LeadMainWindow();
  if (!host || !title.length) return;
  UIWindow *target = LeadBannerWindowFor(host);
  LeadBannerView *banner = sLeadBanner;
  if (banner && !banner.dismissing && banner.window == target) {
    [banner morphToTitle:title detail:detail symbol:symbol tint:tint];
  } else {
    banner = [LeadBannerView new];
    sLeadBanner = banner;
    [banner setTitle:title detail:detail symbol:symbol tint:tint];
    [banner presentInWindow:target host:host];
  }
  banner.tapHandler = onTap;
  banner.longPressHandler = onLongPress;
  banner.duration = MAX(duration, 1.2);
  [banner scheduleDismiss];
}

+ (void)dismiss {
  [sLeadBanner dismiss];
}

@end

@implementation LeadToast

+ (void)showText:(NSString *)text symbol:(NSString *)symbol inView:(UIView *)view {
  UIWindow *window = [view isKindOfClass:[UIWindow class]] ? (UIWindow *)view : view.window;
  [LeadBanner showTitle:text detail:nil symbol:symbol tint:nil duration:1.8 window:window onTap:nil onLongPress:nil];
}

@end

#pragma mark - Navigation + restart pill

@interface LeadNavigationController ()
@property (nonatomic, strong) UIVisualEffectView *pill;
@property (nonatomic, assign) BOOL pillVisible;
@end

@implementation LeadNavigationController

- (void)viewDidLoad {
  [super viewDidLoad];
  self.view.tintColor = UIColor.labelColor;
  UINavigationBarAppearance *edge = [UINavigationBarAppearance new];
  [edge configureWithTransparentBackground];
  edge.backgroundColor = UIColor.systemGroupedBackgroundColor;
  UINavigationBarAppearance *standard = [UINavigationBarAppearance new];
  [standard configureWithDefaultBackground];
  standard.titleTextAttributes = @{ NSFontAttributeName : LeadFont(17, UIFontWeightSemibold) };
  edge.titleTextAttributes = standard.titleTextAttributes;
  self.navigationBar.standardAppearance = standard;
  self.navigationBar.scrollEdgeAppearance = edge;
  self.navigationBar.compactAppearance = standard;

  [self buildPill];
  [[NSNotificationCenter defaultCenter] addObserver:self
                                           selector:@selector(settingsChanged)
                                               name:LeadSettingsDidChangeNotification
                                             object:nil];
}

- (void)dealloc {
  [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)buildPill {
  UIVisualEffectView *pill = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemChromeMaterial]];
  pill.layer.cornerRadius = 26;
  pill.layer.cornerCurve = kCACornerCurveContinuous;
  pill.clipsToBounds = YES;
  pill.translatesAutoresizingMaskIntoConstraints = NO;

  UIImageView *icon = [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:@"arrow.clockwise"
                                                                withConfiguration:[UIImageSymbolConfiguration configurationWithPointSize:14 weight:UIImageSymbolWeightSemibold]]];
  icon.tintColor = UIColor.secondaryLabelColor;
  [icon setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
  UILabel *hint = [UILabel new];
  hint.text = LeadL(@"UI_RESTART_HINT");
  hint.font = LeadFont(13, UIFontWeightMedium);
  hint.textColor = UIColor.secondaryLabelColor;
  hint.numberOfLines = 2;
  hint.adjustsFontSizeToFitWidth = YES;
  hint.minimumScaleFactor = 0.8;

  UIButton *restart = [UIButton buttonWithType:UIButtonTypeCustom];
  [restart setTitle:LeadL(@"UI_RESTART") forState:UIControlStateNormal];
  restart.titleLabel.font = LeadFont(15, UIFontWeightSemibold);
  [restart setTitleColor:UIColor.systemBackgroundColor forState:UIControlStateNormal];
  restart.backgroundColor = UIColor.labelColor;
  restart.layer.cornerRadius = 18;
  restart.layer.cornerCurve = kCACornerCurveContinuous;
  restart.contentEdgeInsets = UIEdgeInsetsMake(0, 18, 0, 18);
  [restart setContentHuggingPriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
  [restart setContentCompressionResistancePriority:UILayoutPriorityRequired forAxis:UILayoutConstraintAxisHorizontal];
  [restart addTarget:self action:@selector(restartTapped) forControlEvents:UIControlEventTouchUpInside];
  [restart addTarget:self action:@selector(restartDown:) forControlEvents:UIControlEventTouchDown | UIControlEventTouchDragEnter];
  [restart addTarget:self action:@selector(restartUp:) forControlEvents:UIControlEventTouchUpOutside | UIControlEventTouchCancel | UIControlEventTouchDragExit | UIControlEventTouchUpInside];

  UIStackView *stack = [[UIStackView alloc] initWithArrangedSubviews:@[ icon, hint, restart ]];
  stack.spacing = 10;
  stack.alignment = UIStackViewAlignmentCenter;
  stack.translatesAutoresizingMaskIntoConstraints = NO;
  [pill.contentView addSubview:stack];
  [self.view addSubview:pill];
  self.pill = pill;

  [NSLayoutConstraint activateConstraints:@[
    [restart.heightAnchor constraintEqualToConstant:36],
    [stack.leadingAnchor constraintEqualToAnchor:pill.contentView.leadingAnchor constant:18],
    [stack.trailingAnchor constraintEqualToAnchor:pill.contentView.trailingAnchor constant:-8],
    [stack.topAnchor constraintEqualToAnchor:pill.contentView.topAnchor constant:8],
    [stack.bottomAnchor constraintEqualToAnchor:pill.contentView.bottomAnchor constant:-8],
    [pill.leadingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.leadingAnchor constant:16],
    [pill.trailingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.trailingAnchor constant:-16],
    [pill.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor constant:-8],
  ]];
  pill.alpha = 0;
  pill.transform = CGAffineTransformMakeTranslation(0, 120);
  pill.hidden = YES;
}

- (void)settingsChanged {
  if (!LeadNeedsRestart() || self.pillVisible) return;
  self.pillVisible = YES;
  self.pill.hidden = NO;
  [self.view bringSubviewToFront:self.pill];
  LeadSpring(0.6, 0.78, ^{
    self.pill.alpha = 1;
    self.pill.transform = CGAffineTransformIdentity;
    self.additionalSafeAreaInsets = UIEdgeInsetsMake(0, 0, 64, 0);
  }, nil);
}

- (void)restartDown:(UIButton *)button {
  LeadSpring(0.3, 0.6, ^{ button.transform = CGAffineTransformMakeScale(0.94, 0.94); }, nil);
}

- (void)restartUp:(UIButton *)button {
  LeadSpring(0.4, 0.5, ^{ button.transform = CGAffineTransformIdentity; }, nil);
}

- (void)restartTapped {
  LeadImpactHaptic(UIImpactFeedbackStyleRigid);
  LeadRestartTelegram();
}

@end

#pragma mark - Text page

@implementation LeadTextViewController {
  NSString *_text;
  BOOL _monospaced;
  UITextView *_textView;
}

- (instancetype)initWithTitle:(NSString *)title text:(NSString *)text monospaced:(BOOL)monospaced {
  self = [super initWithNibName:nil bundle:nil];
  if (self) {
    self.title = title;
    _text = text ?: @"";
    _monospaced = monospaced;
  }
  return self;
}

- (void)viewDidLoad {
  [super viewDidLoad];
  self.view.backgroundColor = UIColor.systemGroupedBackgroundColor;
  _textView = [UITextView new];
  _textView.editable = NO;
  _textView.backgroundColor = UIColor.clearColor;
  _textView.textContainerInset = UIEdgeInsetsMake(16, 16, 32, 16);
  _textView.font = _monospaced ? [UIFont monospacedSystemFontOfSize:12 weight:UIFontWeightRegular] : LeadFont(16, UIFontWeightRegular);
  _textView.textColor = UIColor.labelColor;
  _textView.alwaysBounceVertical = YES;
  _textView.translatesAutoresizingMaskIntoConstraints = NO;
  [self.view addSubview:_textView];
  [NSLayoutConstraint activateConstraints:@[
    [_textView.topAnchor constraintEqualToAnchor:self.view.topAnchor],
    [_textView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
    [_textView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
    [_textView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
  ]];
  [self reloadText];

  if (self.filePath) {
    __weak typeof(self) weakSelf = self;
    UIAction *copy = [UIAction actionWithTitle:LeadL(@"UI_COPY") image:[UIImage systemImageNamed:@"doc.on.doc"] identifier:nil handler:^(__unused UIAction *action) {
      [UIPasteboard generalPasteboard].string = weakSelf.currentText;
      [LeadToast showText:LeadL(@"UI_COPIED") symbol:@"checkmark" inView:weakSelf.view];
    }];
    UIAction *clear = [UIAction actionWithTitle:LeadL(@"UI_CLEAR") image:[UIImage systemImageNamed:@"trash"] identifier:nil handler:^(__unused UIAction *action) {
      [@"" writeToFile:weakSelf.filePath atomically:YES encoding:NSUTF8StringEncoding error:nil];
      [weakSelf reloadText];
      [LeadToast showText:LeadL(@"UI_CLEARED") symbol:@"trash" inView:weakSelf.view];
    }];
    clear.attributes = UIMenuElementAttributesDestructive;
    self.navigationItem.rightBarButtonItem =
        [[UIBarButtonItem alloc] initWithImage:[UIImage systemImageNamed:@"ellipsis.circle"]
                                          menu:[UIMenu menuWithTitle:@"" children:@[ copy, clear ]]];
  }
}

- (NSString *)currentText {
  return _textView.text ?: @"";
}

- (void)reloadText {
  NSString *text = _text;
  if (self.filePath) {
    text = [NSString stringWithContentsOfFile:self.filePath encoding:NSUTF8StringEncoding error:nil];
    if (text.length == 0) text = LeadL(@"UI_LOG_EMPTY");
  }
  _textView.text = text;
  if (self.filePath && text.length > 0) {
    [_textView scrollRangeToVisible:NSMakeRange(text.length - 1, 1)];
  }
}

@end
