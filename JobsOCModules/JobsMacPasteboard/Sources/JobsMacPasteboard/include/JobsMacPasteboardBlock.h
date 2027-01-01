//
//  JobsMacPasteboardBlock.h
//  JobsMacPasteboard
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NSString * _Nullable (^JobsMacReadTextBlock)(void);
typedef BOOL (^JobsMacWriteTextBlock)(NSString *text);

NS_ASSUME_NONNULL_END
