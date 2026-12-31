//
//  NSWindow+JobsLab.m
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "NSWindow+JobsLab.h"

@implementation NSWindow (JobsLab)

+ (JobsRetNSWindowByViewBlock)initByLabContent {
    return ^NSWindow *(NSView *view) {
        NSWindowStyleMask style = NSWindowStyleMaskTitled |
                                  NSWindowStyleMaskClosable |
                                  NSWindowStyleMaskMiniaturizable |
                                  NSWindowStyleMaskResizable;
        NSWindow *window = [[NSWindow alloc] initWithContentRect:NSMakeRect(0, 0, 980, 640)
                                                       styleMask:style
                                                         backing:NSBackingStoreBuffered
                                                           defer:NO];
        window.releasedWhenClosed = NO;
        window.tabbingMode = NSWindowTabbingModeDisallowed;
        window.contentView = view;
        window.contentMinSize = NSMakeSize(790, 550);
        return window;
    };
}

- (JobsRetNSWindowByStringBlock)byTitle {
    return ^NSWindow *(NSString *title) {
        self.title = title;
        return self;
    };
}

- (JobsRetNSWindowBlock)byCenter {
    return ^NSWindow *{
        [self center];
        return self;
    };
}

@end
