#include "../shared/ZKSwizzle.h"

@interface NSObject (BTC)
@end

@implementation NSObject (BTC)
+ (void)load {
#ifdef DEBUG
    NSLog(@"=== BTC Loaded === ");
#endif
    [[NSUserDefaults standardUserDefaults] registerDefaults:@{
        @"NSToolbarItemViewerSupportsSelectionRollover": @NO,
        @"NSToolbarCompatibilityExpansionMetrics": @YES,
        @"NSToolbarItemStandardItemsUseSymbolImages": @NO,
        @"NSToolbarSidebarItemUseSymbolImages": @NO,
        @"NSToolbarCloudSharingItemUseSymbolImages": @NO,
        @"NSAlertMetricsGatheringEnabled": @NO, // Only effective on macOS 11 and 12 - see BTCNSAlert.m for macOS 13 and later
        
#ifdef APPLY_SYRAH
        // Disabled generally because it turns Control Center module selection oval and uneven padding between elements
        // Enabled in experimental Yosemite mode because this is more convenient
        // Revert some Big Sur-era addons
        @"NSStatusItemSpacing": @9.0,
        @"NSStatusItemSelectionPadding": @0.0,
#endif
        
        @"com.apple.SwiftUI.MacUnbridgedSlider": @NO,
        @"com.apple.SwiftUI.MacUnbridgedButtons": @NO,
        @"com.apple.SwiftUI.MacUnbridgedFormBoxes": @NO,
        @"com.apple.SwiftUI.MacUnbridgedMenuButtons": @NO,
        @"com.apple.SwiftUI.MacUnbridgedBorderedPickerButtons": @NO,
        @"NSAlertGlassSolariumEnabled": @NO,
        @"NSGlassMenusEnabled": @NO,
        @"NSGlassMenuLayoutEnabled": @NO,
        @"NSMenuEnableActionImages": @NO,
        
        // Mitigate later Tahoe updates, plus GoldenGate
        @"NSConvolutionOverride1": @5.0,
        @"NSConvolutionOverride2": @5.0,
        
        // Miscellaneous
        @"NSButtonAdjustAlignmentRectInsetsForGladeArtwork": @NO,
        @"NSTextFieldGalaIntrinsicContentSizeBehavior": @YES,
        @"NSTextFieldMaintainIntrinsicWidthForWrappers": @NO,
        @"NSCellUseLegacyFontSize": @YES,
        //@"NSWindowShouldAlwaysFloatTitlebar": @NO, // CAUSES VISIBILITY ISSUES
        @"NSButtonMayNeedLegacyAutomaticBezelStyleBehavior": @YES,
        @"NSImageSubstituteSymbolImages": @NO, // Old checkmark in context menus
        @"_NSTextViewSkyGlowEnabled": @NO,
        @"NSUsesTextLayoutManagerForFieldEditor": @NO,
        @"NSScrollViewExtendContentUnderAccessoryBars": @NO,
        
        @"NSSidebarUsesGoldenMetrics": @NO,
    }];
}

@end
