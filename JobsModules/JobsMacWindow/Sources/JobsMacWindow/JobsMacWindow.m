//
//  JobsMacWindow.m
//  JobsMacWindow
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "JobsMacWindow.h"

@implementation JobsMacWindow {
    __weak NSWindow *_owner;
    NSValue *_original;
}

- (BOOL)canRestore {
    return _owner && _original;
}

- (BOOL)apply:(JobsMacWindowPlacement)placement
           to:(NSWindow *)window {
    NSScreen *screen = window.screen ?: NSScreen.mainScreen;
    if (!screen || (window.styleMask & NSWindowStyleMaskFullScreen)) {
        return NO;
    }
    NSValue *saved = _owner == window ? _original : nil;
    if (placement == JobsMacWindowPlacementRestore && saved) {
        /// 原显示器已拔出时，回退到当前窗口所在屏幕。
        NSRect rect = saved.rectValue;
        NSPoint center = NSMakePoint(NSMidX(rect), NSMidY(rect));
        for (NSScreen *candidate in NSScreen.screens) {
            if (NSPointInRect(center, candidate.frame)) {
                screen = candidate;
                break;
            }
        }
    }
    NSRect before = window.frame;
    NSValue *target = [JobsMacWindow frameFor:placement
                                      current:before
                                     original:saved
                                      visible:screen.visibleFrame
                                      minimum:window.minSize
                                      maximum:window.maxSize];
    if (!target) {
        return NO;
    }
    if (placement == JobsMacWindowPlacementRestore) {
        _owner = nil;
        _original = nil;
    } else if (!saved) {
        _owner = window;
        _original = [NSValue valueWithRect:before];
    }
    [window setFrame:target.rectValue display:YES];
    return YES;
}

- (instancetype)setFloating:(BOOL)enabled
                         on:(NSWindow *)window {
    window.level = enabled ? NSFloatingWindowLevel : NSNormalWindowLevel;
    return self;
}

+ (nullable NSValue *)frameFor:(JobsMacWindowPlacement)placement
                       current:(NSRect)current
                      original:(nullable NSValue *)original
                       visible:(NSRect)visible
                       minimum:(NSSize)minimum
                       maximum:(NSSize)maximum {
    if (NSIsEmptyRect(visible) ||
        NSWidth(visible) < minimum.width ||
        NSHeight(visible) < minimum.height ||
        maximum.width < minimum.width ||
        maximum.height < minimum.height) {
        return nil;
    }

    NSRect proposed;
    switch (placement) {
        /// 按当前尺寸居中。
        case JobsMacWindowPlacementCenter:
            proposed = current;
            break;
        /// 奇数宽的可用区域将多出的一点给右半屏。
        case JobsMacWindowPlacementLeft:
        case JobsMacWindowPlacementRight: {
            proposed = visible;
            CGFloat half = floor(NSWidth(visible) / 2);
            proposed.size.width = placement == JobsMacWindowPlacementLeft ? half : NSWidth(visible) - half;
            break;
        }
        /// 不为没有快照的窗口生成虚假的恢复位置。
        case JobsMacWindowPlacementRestore:
            if (!original) {
                return nil;
            }
            proposed = original.rectValue;
            break;
        /// 未知布局不移动窗口。
        default:
            return nil;
    }

    CGFloat width = MIN(MIN(MAX(NSWidth(proposed), minimum.width), maximum.width), NSWidth(visible));
    CGFloat height = MIN(MIN(MAX(NSHeight(proposed), minimum.height), maximum.height), NSHeight(visible));
    CGFloat x = NSMinX(proposed);
    CGFloat y = NSMinY(proposed);
    if (placement == JobsMacWindowPlacementCenter) {
        x = NSMidX(visible) - width / 2;
        y = NSMidY(visible) - height / 2;
    } else if (placement == JobsMacWindowPlacementRight) {
        x = NSMaxX(visible) - width;
    }
    x = MIN(MAX(x, NSMinX(visible)), NSMaxX(visible) - width);
    y = MIN(MAX(y, NSMinY(visible)), NSMaxY(visible) - height);
    return [NSValue valueWithRect:NSMakeRect(x, y, width, height)];
}

@end
