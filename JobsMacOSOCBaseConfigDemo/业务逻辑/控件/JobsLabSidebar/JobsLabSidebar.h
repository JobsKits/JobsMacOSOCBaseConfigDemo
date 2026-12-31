//
//  JobsLabSidebar.h
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import <AppKit/AppKit.h>
#import "JobsMakes.h"
#import "NSTextField+JobsLab.h"
#import "JobsMacOSOC-Swift.h"

NS_ASSUME_NONNULL_BEGIN

@interface JobsLabSidebar : NSVisualEffectView

- (instancetype)initWithModel:(JobsLabModel *)model;
- (void)refresh;

@end

NS_ASSUME_NONNULL_END
