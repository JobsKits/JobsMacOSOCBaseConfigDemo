//
//  JobsMacWindow.h
//  JobsMacWindow
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import <AppKit/AppKit.h>

NS_ASSUME_NONNULL_BEGIN

#ifndef Prop
#define Prop(s, ...) @property(nonatomic, s, ##__VA_ARGS__)
#endif

typedef NS_ENUM(NSInteger, JobsMacWindowPlacement) {
    JobsMacWindowPlacementCenter,
    JobsMacWindowPlacementLeft,
    JobsMacWindowPlacementRight,
    JobsMacWindowPlacementRestore
} NS_SWIFT_NAME(JobsMacWindow.Placement);

/// 每扇窗口持有一个实例，连续调整时只记录首次调整前的位置。
@interface JobsMacWindow : NSObject

Prop(readonly) BOOL canRestore;
- (BOOL)apply:(JobsMacWindowPlacement)placement
           to:(NSWindow *)window NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(apply(_:to:));
- (instancetype)setFloating:(BOOL)enabled
                         on:(NSWindow *)window NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(setFloating(_:on:));

/// 纯几何计算。原始矩形用 NSValue 包装，无法安全放置时返回 nil。
+ (nullable NSValue *)frameFor:(JobsMacWindowPlacement)placement
                       current:(NSRect)current
                      original:(nullable NSValue *)original
                       visible:(NSRect)visible
                       minimum:(NSSize)minimum
                       maximum:(NSSize)maximum NS_SWIFT_NAME(frame(for:current:original:visible:minimum:maximum:));

@end

NS_ASSUME_NONNULL_END
