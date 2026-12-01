#include <AppKit/AppKit.h>
#include "../../../shared/ZKSwizzle.h"
#include "../../../BTCPhotosWindow.h"

@interface NSWindow ()
- (BOOL)_isUtilityWindow;
@end

@interface NSSheetMoveHelper : NSObject
@end

hook(NSWindow)
- (instancetype)initWithContentRect:(NSRect)contentRect styleMask:(NSWindowStyleMask)style backing:(NSBackingStoreType)backingStoreType defer:(BOOL)flag {
    NSString *bundleIdentifier = NSBundle.mainBundle.bundleIdentifier;
    if ([bundleIdentifier isEqualToString:@"com.apple.iCal"] || [bundleIdentifier isEqualToString:@"com.apple.freeform"]) {
        style &= ~NSWindowStyleMaskFullSizeContentView;
    }
    
    if ([[self className] isEqualToString:@"_NSAlertPanel"] || // NSAlert - prepare for titlebar stuff
        [[self className] isEqualToString:@"LAAuthWindow"] ||
        [[self className] isEqualToString:@"SFAuthenticationWindow"]) {
        style &= ~NSWindowStyleMaskFullSizeContentView;
    }
    return ZKOrig(id, contentRect, style, backingStoreType, flag);
}

- (BOOL)titlebarAppearsTransparent {
    if ([NSBundle.mainBundle.bundleIdentifier isEqualToString:@"com.apple.Notes"] || [NSBundle.mainBundle.bundleIdentifier isEqualToString:@"com.apple.TV"] || [NSBundle.mainBundle.bundleIdentifier isEqualToString:@"com.apple.iCal"] || [NSBundle.mainBundle.bundleIdentifier isEqualToString:@"com.apple.freeform"] ||
        (([(NSWindow*)self isKindOfClass:[NSPanel class]]) && ![[self className] isEqualToString:@"_NSAlertPanel"])) {
        return NO;
    }
    
    
    if ([[self className] isEqualToString:@"_NSAlertPanel"]
        || [[self className] isEqualToString:@"LAAuthWindow"]
        || [[self className] isEqualToString:@"SFAuthenticationWindow"]) {
        return NO;
    }

    return ZKOrig(BOOL);
}

- (NSUInteger)sheetBehavior {
    return 3;
}

- (void)setTitlebarHeight:(CGFloat)value {
    if ([NSBundle.mainBundle.bundleIdentifier isEqualToString:@"com.apple.TV"]) {
        return;
    }
    ZKOrig(void, value);
}

// Tahoe (well, earlier versions of it) seems to read from this value exclusively for the corner radius. Why, I'm not sure...
- (double)_bottomCornerRadius {
#ifdef APPLY_BUNDLE
    return 5.0;
#else
    return 9.0; // We check if the theme bundle is being applied - use standard Sequoia radius if not
#endif
}

- (NSWindowTitleVisibility)titleVisibility {
    return [NSBundle.mainBundle.bundleIdentifier isEqualToString:@"com.apple.systempreferences"] ? NSWindowTitleHidden : ZKOrig(long long);
}

// Get rid of the new translucent separator for standard titlebars
- (NSTitlebarSeparatorStyle)titlebarSeparatorStyle {
    return NSTitlebarSeparatorStyleNone;
}

// Get rid of the new translucent separator for toolbar titlebars
- (NSTitlebarSeparatorStyle)contentTitlebarSeparatorStyle {
    return NSTitlebarSeparatorStyleNone;
}

endhook

hook(NSWindow, BTCDefaultWindowToolbarStyle)
- (NSWindowToolbarStyle)toolbarStyle {
    return NSWindowToolbarStyleUnified;
}
- (void)setToolbarStyle:(NSWindowToolbarStyle)toolbarStyle {
    return ZKOrig(void, NSWindowToolbarStyleUnified);
}
endhook

hook(NSSheetMoveHelper)
- (instancetype)initWithSheet:(id)sheet {
    NSSheetMoveHelper *helper = _orig(NSSheetMoveHelper *, sheet);
    NSInteger *animationStyle = &ZKHookIvar(helper, NSInteger, "_animationStyle");
    *animationStyle = 0;

    return self;
}
endhook

hook(NSWindow, BTCDisableSectionTracking)
- (id)_sidebarTrackingAdapter {
    return nil;
}
endhook

hook(NSSavePanelServicePanel, BTCDisableSectionTracking)
- (id)_sidebarTrackingAdapter {
    return nil;
}
endhook
