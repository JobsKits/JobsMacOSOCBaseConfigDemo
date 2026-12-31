//
//  JobsMacFileInfo.h
//  JobsMacFiles
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

#ifndef Prop
#define Prop(s, ...) @property(nonatomic, s, ##__VA_ARGS__)
#endif

@interface JobsMacFileInfo : NSObject

Prop(copy, readonly) NSURL *url;
Prop(copy, readonly) NSString *name;
Prop(copy, readonly, nullable) NSNumber *size;
Prop(copy, readonly, nullable) NSDate *modifiedAt;

- (instancetype)init NS_UNAVAILABLE;
- (instancetype)initWithURL:(NSURL *)url
                       size:(nullable NSNumber *)size
                 modifiedAt:(nullable NSDate *)modifiedAt NS_DESIGNATED_INITIALIZER;

@end

NS_ASSUME_NONNULL_END
