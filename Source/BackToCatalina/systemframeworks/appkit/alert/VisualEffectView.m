//
//  VisualEffectView.m
//  BackToCatalina
//
//  Created by ittrgrey on 01/12/2026.
//

#include "../../../shared/CommonDef.h"
#include "../../../shared/ZKSwizzle.h"
#include <AppKit/AppKit.h>

// Revert visual effect usage on NSAlert; was not a thing prior to Big Sur
hook(NSVisualEffectView)

- (void)setMaterial:(NSVisualEffectMaterial)material {
    // Make it invisible for these windows...
    // This will also allow us to actually *see* the titlebar! Yay
    if ([[[(id)self window] className] isEqualToString:@"_NSAlertPanel"] ||
        [[[(id)self window] className] isEqualToString:@"LAAuthWindow"] ||
        [[[(id)self window] className] isEqualToString:@"SFAuthenticationWindow"]) {
        return ZKOrig(void, material == NSVisualEffectMaterialTitlebar ? NSVisualEffectMaterialTitlebar : NSVisualEffectMaterialWindowBackground);
    }
    
    return ZKOrig(void, material);
}

endhook
