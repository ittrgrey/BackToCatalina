//
//  ImageCell.m
//  BackToCatalina
//
//  Created by ittrgrey on 21/11/2026.
//

#include <AppKit/AppKit.h>
#include "../../../shared/ZKSwizzle.h"

hook(NSImageCell)

- (void)_setSidebarTintConfiguration:(NSTintConfiguration*)tintConfiguration {
    if (tintConfiguration == [NSTintConfiguration defaultTintConfiguration]) {
        // Restore legacy behaviour for sidebar tinting...
        tintConfiguration = [NSTintConfiguration monochromeTintConfiguration];
    }
    
    return ZKOrig(void, tintConfiguration);
}

endhook
