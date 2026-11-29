//
//  CAFilter.h
//  BackToCatalina
//
//  Created by ittrgrey on 22/11/2026.
//

#include <QuartzCore/CABase.h>

@interface CAFilter : NSObject <NSCopying, NSMutableCopying, NSSecureCoding>

@property (copy) NSString *name;
@property (getter=isEnabled) BOOL enabled;
@property BOOL cachesInputImage;

+ (instancetype)filterWithType:(NSString *)type;
+ (instancetype)filterWithName:(NSString *)name;
+ (NSArray<NSString *> *)filterTypes;

- (instancetype)initWithType:(NSString *)type;
- (instancetype)initWithName:(NSString *)name;

@end

// Filter type constants
extern NSString * const kCAFilterGaussianBlur;
extern NSString * const kCAFilterColorSaturate;
extern NSString * const kCAFilterColorBrightness;
extern NSString * const kCAFilterColorContrast;
extern NSString * const kCAFilterColorMatrix;
extern NSString * const kCAFilterColorInvert;
extern NSString * const kCAFilterColorHueRotate;
extern NSString * const kCAFilterColorMonochrome;
extern NSString * const kCAFilterMultiplyColor;
extern NSString * const kCAFilterMultiplyGradient;

// Blend mode filter constants
extern NSString * const kCAFilterNormalBlendMode;
extern NSString * const kCAFilterMultiplyBlendMode;
extern NSString * const kCAFilterDarkenBlendMode;
extern NSString * const kCAFilterLightenBlendMode;
extern NSString * const kCAFilterColorBurnBlendMode;
extern NSString * const kCAFilterColorDodgeBlendMode;
extern NSString * const kCAFilterLinearBurnBlendMode;
extern NSString * const kCAFilterLinearDodgeBlendMode;
extern NSString * const kCAFilterOverlayBlendMode;
extern NSString * const kCAFilterSoftLightBlendMode;
extern NSString * const kCAFilterHardLightBlendMode;
extern NSString * const kCAFilterVividLightBlendMode;
extern NSString * const kCAFilterLinearLightBlendMode;
extern NSString * const kCAFilterPinLightBlendMode;
extern NSString * const kCAFilterHardMixBlendMode;
extern NSString * const kCAFilterDifferenceBlendMode;
extern NSString * const kCAFilterExclusionBlendMode;
extern NSString * const kCAFilterSubtractBlendMode;
extern NSString * const kCAFilterDivideBlendMode;
extern NSString * const kCAFilterScreenBlendMode;
extern NSString * const kCAFilterPlusD;
extern NSString * const kCAFilterPlusL;
extern NSString * const kCAFilterClear;
extern NSString * const kCAFilterCopy;
extern NSString * const kCAFilterSourceIn;
extern NSString * const kCAFilterSourceOut;
extern NSString * const kCAFilterSourceAtop;
extern NSString * const kCAFilterDestOver;
extern NSString * const kCAFilterDestIn;
extern NSString * const kCAFilterDestOut;
extern NSString * const kCAFilterDestAtop;
extern NSString * const kCAFilterXor;
