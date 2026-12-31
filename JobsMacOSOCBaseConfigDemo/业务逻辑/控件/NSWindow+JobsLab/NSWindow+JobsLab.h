//
//  NSWindow+JobsLab.h
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "JobsBlock.h"

NS_ASSUME_NONNULL_BEGIN

@interface NSWindow (JobsLab)

+ (JobsRetNSWindowByViewBlock)initByLabContent;
- (JobsRetNSWindowByStringBlock)byTitle;
- (JobsRetNSWindowBlock)byCenter;

@end

NS_ASSUME_NONNULL_END
