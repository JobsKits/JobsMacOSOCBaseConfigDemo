//
//  JobsLabView.h
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import <AppKit/AppKit.h>
#import "JobsMakes.h"
#import "JobsLabSidebar.h"
#import "JobsLabActions.h"
#import "NSTextField+JobsLab.h"

NS_ASSUME_NONNULL_BEGIN

@interface JobsLabView : NSView <NSTextViewDelegate>

- (void)attachToWindow:(NSWindow *)window;

@end

NS_ASSUME_NONNULL_END
