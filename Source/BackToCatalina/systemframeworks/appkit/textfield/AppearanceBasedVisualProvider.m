//
//  AppearanceBasedVisualProvider.m
//  BackToCatalina
//
//  Created by ittrgrey on 21/11/2026.
//

#include <AppKit/AppKit.h>
#include "../../../shared/ZKSwizzle.h"

hook(NSTextFieldAppearanceBasedVisualProvider)

// Revert to 10.15 behaviour
+ (BOOL)wantsSeparatedSubviewsWithBezelConfiguration:(id)bezelConfiguration {
    return NO;
}

endhook
