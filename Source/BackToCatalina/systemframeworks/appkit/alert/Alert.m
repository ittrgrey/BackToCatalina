#include <AppKit/AppKit.h>
#include "../../../shared/dobby.h"
#include "../../../shared/ZKSwizzle.h"

hook(NSAlert)

- (void)_resetLayoutDone {
    ZKOrig(void);
    int* layoutStyle = &ZKHookIvar(self, int, "_layoutStyle");
    if (layoutStyle) {
        *layoutStyle = 3;
    }
}

- (void)_buildLayoutConstraintsForWideAppearance:(NSAppearance*)appearance views:(id)views metrics:(id)metrics title:(NSString*)title formattedMessage:(NSString*)message numButtons:(unsigned long long)buttons hasSecond:(BOOL)second {
    ZKOrig(void, appearance, views, metrics, title, message, buttons, second);
    
    CGFloat* minPanelWidth = &ZKHookIvar(self, CGFloat, "_minPanelWidth");
    if (minPanelWidth) {
        *minPanelWidth = 420;
    }
}

endhook

hook(_NSAlertPanel)

- (void)setFrame:(NSRect)frameRect display:(BOOL)flag {
    if (![(id)self isSheet]) {
        frameRect.size.height -= 22.0;
    }
    
    return ZKOrig(void, frameRect, flag);
}

endhook

hook(_NSAlertImageView)

- (void)setFrame:(CGRect)frame {
    if (![[(id)self window] isSheet]) {
        frame.origin.y -= 15;
    }
    
    return ZKOrig(void, frame);
}

endhook

// Revert visual effect usage on NSAlert; was not a thing prior to Big Sur
hook(NSVisualEffectView)

- (void)setMaterial:(NSVisualEffectMaterial)material {
    // Make it invisible for these windows...
    if ([[[(id)self window] className] isEqualToString:@"_NSAlertPanel"] ||
        [[[(id)self window] className] isEqualToString:@"LAAuthWindow"] ||
        [[[(id)self window] className] isEqualToString:@"SFAuthenticationWindow"]) {
        return ZKOrig(void, material == NSVisualEffectMaterialTitlebar ? NSVisualEffectMaterialTitlebar : NSVisualEffectMaterialWindowBackground);
    }
    
    return ZKOrig(void, material);
}

endhook
