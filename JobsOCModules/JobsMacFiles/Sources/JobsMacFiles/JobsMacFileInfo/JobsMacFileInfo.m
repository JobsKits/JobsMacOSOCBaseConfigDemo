//
//  JobsMacFileInfo.m
//  JobsMacFiles
//
//  Created by Jobs on 2026年12月31日，星期四.
//

#import "JobsMacFileInfo.h"

@implementation JobsMacFileInfo

- (instancetype)initWithURL:(NSURL *)url
                       size:(nullable NSNumber *)size
                 modifiedAt:(nullable NSDate *)modifiedAt {
    if (self = [super init]) {
        _url = url.copy;
        _name = url.lastPathComponent;
        _size = size.copy;
        _modifiedAt = modifiedAt.copy;
    };return self;
}

@end
