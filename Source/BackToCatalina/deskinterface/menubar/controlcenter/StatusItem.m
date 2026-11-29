//
//  StatusItem.m
//  BackToCatalina
//
//  Created by ittrgrey on 18/11/2026.
//

#include "../../../shared/CommonDef.h"
#include "../../../shared/ZKSwizzle.h"
#include <AppKit/AppKit.h>

hook(NSStatusItem)

// Remove shadowing from the text, as we all know that didn't exist in Yosemite-Catalina
- (BOOL)_clientDrawsShadow {
    return NO;
}

- (BOOL)_allowItemDragging {
    return YES;
}

// Ensure it is drawn correctly (only handling light mode menubar at the moment...)
- (NSAppearance*)effectiveAppearance {
    return [NSAppearance appearanceNamed:NSAppearanceNameAqua];
}

endhook
