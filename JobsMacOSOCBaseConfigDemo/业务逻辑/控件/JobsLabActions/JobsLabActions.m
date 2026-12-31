//
//  JobsLabActions.m
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "JobsLabActions.h"

@implementation JobsLabActions {
    JobsLabModel *_model;
}

- (instancetype)initWithModel:(JobsLabModel *)model {
    if (self = [super initWithFrame:NSZeroRect]) {
        _model = model;
        self.translatesAutoresizingMaskIntoConstraints = NO;
        [self setContentCompressionResistancePriority:NSLayoutPriorityRequired
                                       forOrientation:NSLayoutConstraintOrientationVertical];
    };return self;
}

- (void)refresh {
    NSArray<NSString *> *titles = _model.actions;
    while (self.subviews.count > titles.count) {
        [self.subviews.lastObject removeFromSuperview];
    }
    for (NSInteger index = 0; index < (NSInteger)titles.count; index++) {
        NSButton *button;
        if (index < (NSInteger)self.subviews.count) {
            button = self.subviews[index];
        } else {
            button = [NSButton buttonWithTitle:@"" target:self action:@selector(invoke:)];
            button.tag = index;
            button.controlSize = NSControlSizeLarge;
            button.accessibilityIdentifier = [NSString stringWithFormat:@"lab.action.%ld", (long)index];
            if (index == 0) {
                button.bezelColor = NSColor.controlAccentColor;
            }
            [self addSubview:button];
        }
        button.title = titles[index];
        button.enabled = [_model isEnabledAt:index];
    }
    self.needsLayout = YES;
    [self invalidateIntrinsicContentSize];
}

- (void)invoke:(NSButton *)sender {
    [_model performActionAt:sender.tag];
}

- (BOOL)isFlipped {
    return YES;
}

- (void)setFrameSize:(NSSize)size {
    CGFloat previous = self.bounds.size.width;
    [super setFrameSize:size];
    if (previous != size.width) {
        [self invalidateIntrinsicContentSize];
    }
}

/// 按本机实际字体和翻译测量，窄窗口或较长译文时整颗按钮换行。
- (CGFloat)measureRows:(BOOL)place {
    CGFloat width = NSWidth(self.bounds);
    CGFloat x = 0;
    CGFloat y = 0;
    CGFloat height = 0;
    for (NSButton *button in self.subviews) {
        NSSize size = button.intrinsicContentSize;
        size.width = ceil(MAX(76, size.width));
        size.height = ceil(size.height);
        if (x > 0 && x + size.width > width) {
            x = 0;
            y += height + 6;
            height = 0;
        }
        if (place) {
            button.frame = NSMakeRect(x, y, size.width, size.height);
        }
        x += size.width + 8;
        height = MAX(height, size.height);
    };return y + height;
}

- (NSSize)intrinsicContentSize {
    return NSMakeSize(NSViewNoIntrinsicMetric, [self measureRows:NO]);
}

- (void)layout {
    [super layout];
    [self measureRows:YES];
}

@end
