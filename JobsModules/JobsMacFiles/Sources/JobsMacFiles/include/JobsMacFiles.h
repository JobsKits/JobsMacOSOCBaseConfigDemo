//
//  JobsMacFiles.h
//  JobsMacFiles
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import <AppKit/AppKit.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>
#import "JobsMacFileInfo.h"

NS_ASSUME_NONNULL_BEGIN

@interface JobsMacFiles : NSObject

/// 用户取消时，结果与错误同时为空。
+ (void)chooseFileIn:(NSWindow *)window
   completionHandler:(void (^)(JobsMacFileInfo * _Nullable_result file, NSError * _Nullable error))completionHandler
    NS_SWIFT_UI_ACTOR NS_SWIFT_ASYNC_NAME(chooseFile(in:));

+ (void)export:(NSString *)text
 suggestedName:(NSString *)suggestedName
            in:(NSWindow *)window
completionHandler:(void (^)(NSURL * _Nullable_result url, NSError * _Nullable error))completionHandler
    NS_SWIFT_UI_ACTOR NS_SWIFT_ASYNC_NAME(export(_:suggestedName:in:));

+ (nullable JobsMacFileInfo *)infoFor:(NSURL *)url
                                error:(NSError **)error NS_SWIFT_NAME(info(for:));

+ (BOOL)reveal:(NSURL *)url
         error:(NSError **)error NS_SWIFT_UI_ACTOR NS_SWIFT_NAME(reveal(_:));

/// 仅供已取得写入授权的本地 URL 使用。
+ (BOOL)writeText:(NSString *)text
               to:(NSURL *)url
            error:(NSError **)error NS_SWIFT_NAME(writeText(_:to:));

@end

NS_ASSUME_NONNULL_END
