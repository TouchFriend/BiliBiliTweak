//
//  NJChangePlaybackRateTool.h
//  BiliBiliTweak
//
//  Created by touchWorld on 2025/10/30.
//

#import <Foundation/Foundation.h>
#import "BBPlayerPlayerRateModel.h"



NS_ASSUME_NONNULL_BEGIN

@interface NJChangePlaybackRateTool : NSObject

- (instancetype)init;

/// 播放速度数组
+ (NSArray<NSString *> *)playbackRates;

/// 获取当前的播放速度
/// @return 返回旧的播放速度
+ (NSArray<NSString *> *)currentPlaybackRates;


/// 修改播放速度
/// - Parameter rateArray: 旧的的播放速度
/// @return 返回新的播放速度
- (NSArray *)changePlaybackRateWithRateArray:(NSArray *)rateArray;

/// 兼容的系统版本
/// @return 返回兼容的系统版本
+ (NSArray<NSString *> *)compatibleSystemVersions;

/// 是否兼容当前系统版本
/// @return 返回是否兼容当前系统版本
+ (BOOL)compatibleCurrentSystemVersion;

@end

NS_ASSUME_NONNULL_END
