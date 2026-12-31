//
//  NSTextField+JobsLab.h
//  JobsMacOSOC
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "JobsBlock.h"

NS_ASSUME_NONNULL_BEGIN

@interface NSTextField (JobsLab)

+ (NSTextField *)jobsLabelWithFont:(NSFont *)font color:(NSColor *)color lines:(NSInteger)lines;
- (JobsRetNSTextFieldByStringBlock)byStringValue;
- (JobsRetNSTextFieldByStringBlock)byToolTip;

@end

NS_ASSUME_NONNULL_END
