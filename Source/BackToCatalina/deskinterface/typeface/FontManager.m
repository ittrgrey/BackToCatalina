//
//  FontManager.m
//  BackToCatalina
//
//  Created by ittrgrey on 19/11/2026.
//

#include "FontManager.h"
#include "../../shared/CommonDef.h"
#include "../../shared/ZKSwizzle.h"
#include "../../shared/dobby.h"
#include <CoreText/CoreText.h>
#include <CoreText/CTFontDescriptor.h>

CTFontRef (*FontCreateWithFontDescriptorOld)(CTFontDescriptorRef _Nonnull descriptor, CGFloat size, const CGAffineTransform * _Nullable matrix);
// Helvetica Neue restoration
CTFontRef FontCreateWithFontDescriptorNew(CTFontDescriptorRef _Nonnull descriptor, CGFloat size, const CGAffineTransform * _Nullable matrix) {
    CTFontRef orig = FontCreateWithFontDescriptorOld(descriptor, size, matrix);
    CFDictionaryRef dictionary = CTFontDescriptorCopyAttributes(descriptor);
    NSString *fontName = CFDictionaryGetValue(dictionary, (__bridge CFStringRef)NSFontNameAttribute);
    NSString *fontTraits = CFDictionaryGetValue(dictionary, (__bridge CFStringRef)NSFontTraitsAttribute);
    NSString *uiAttr = CFDictionaryGetValue(dictionary, @"NSCTFontUIUsageAttribute");
    if (uiAttr || (!fontName && fontTraits) || ([fontName containsString:@"AppleSystemUIFont"] &&
         !([NSBundle.mainBundle.bundleIdentifier containsString:@"Passwords"]
            || [NSBundle.mainBundle.bundleIdentifier containsString:@"Safari"] ))) {
        NSMutableDictionary *mutableDictionary = [(__bridge NSDictionary *)dictionary mutableCopy];
        [mutableDictionary removeObjectForKey:@"NSCTFontTraitsAttribute"];
        [mutableDictionary removeObjectForKey:@"NSCTFontUIUsageAttribute"];
        
        // This is a massive if-statement loop because you can only use integers in switch-case statements in Objective-C
        // Which is, well, stupid, but whatever
        // I blame Apple for making me write YandereDev-esque code here...
        
        // Helvetica Neue "DeskInterface" variant was used in Yosemite, which in simple terms is a completely separate version of the font that was crafted solely for the desktop user interface
        // Why not just use standard Helvetica Neue? Ask Apple I guess... or Jony Ive given he doesn't work there anymore
        if ([fontName containsString:@"Heavy"] || [uiAttr containsString:@"Heavy"])
            [mutableDictionary setValue:@".HelveticaNeueDeskInterface-Heavy" forKey:kCTFontNameAttribute];
        else if ([fontName containsString:@"Bold"] ||
                 [fontName containsString:@"Demi"] ||
                 [fontName containsString:@"Emphasized"] ||
                 [fontName containsString:@"Headline"] ||
                 [uiAttr containsString:@"Bold"] ||
                 [uiAttr containsString:@"Demi"] ||
                 [uiAttr containsString:@"Emphasized"] ||
                 [uiAttr containsString:@"Headline"])
            [mutableDictionary setValue:@".HelveticaNeueDeskInterface-Bold" forKey:kCTFontNameAttribute];
        else if ([fontName containsString:@"Medium"] || [uiAttr containsString:@"Medium"])
            [mutableDictionary setValue:@".HelveticaNeueDeskInterface-MediumP4" forKey:kCTFontNameAttribute];
        else if ([fontName containsString:@"Light"] || [uiAttr containsString:@"Light"])
            [mutableDictionary setValue:@".HelveticaNeueDeskInterface-Light" forKey:kCTFontNameAttribute];
        else if ([fontName containsString:@"Thin"] || [uiAttr containsString:@"Thin"])
            [mutableDictionary setValue:@".HelveticaNeueDeskInterface-Thin" forKey:kCTFontNameAttribute];
        else
            [mutableDictionary setValue:@".HelveticaNeueDeskInterface-Regular" forKey:kCTFontNameAttribute];
       
        CTFontDescriptorRef newDescriptor = CTFontDescriptorCreateWithAttributes((__bridge CFDictionaryRef)mutableDictionary);
        if (newDescriptor) {
            CTFontRef newFont = FontCreateWithFontDescriptorOld(newDescriptor ? newDescriptor : descriptor, size, matrix);
            CFRelease(newDescriptor);
            return newFont ? newFont : orig;
        }
    }
    
    return orig;
}

uint64_t (*ShouldSubstituteInvisibleFontNameOld)(CFStringRef fontName, const CFStringRef stringRef);
uint64_t ShouldSubstituteInvisibleFontNameNew(CFStringRef fontName, const CFStringRef stringRef) {
    if (CFStringFind(fontName, CFSTR("."), 0).location != kCFNotFound) {
        return 0;
    }
    
    return ShouldSubstituteInvisibleFontNameOld(fontName, stringRef);
}

#ifdef APPLY_SYRAH
__attribute__((constructor))
static void FontHooksInit(void) {
    DobbyHook(DobbySymbolResolver(NULL, "CTFontCreateWithFontDescriptor"), FontCreateWithFontDescriptorNew, (void**)&FontCreateWithFontDescriptorOld);

    CFErrorRef error;
    CTFontManagerRegisterFontsForURL(CFURLCreateWithString(NULL, CFSTR("/private/var/ammonia/core/tweaks/libBackToCatalina/BTC_VisualStyle.bundle/Contents/Resources/HelveticaNeueDeskInterface.ttc"), NULL), kCTFontManagerScopeProcess, &error);
    CTFontManagerRegisterFontsForURL(CFURLCreateWithString(NULL, CFSTR("/private/var/ammonia/core/tweaks/libBackToCatalina/BTC_VisualStyle.bundle/Contents/Resources/HelveticaNeueDeskInterface-Heavy.ttf"), NULL), kCTFontManagerScopeProcess, &error);
    CTFontManagerRegisterFontsForURL(CFURLCreateWithString(NULL, CFSTR("/private/var/ammonia/core/tweaks/libBackToCatalina/BTC_VisualStyle.bundle/Contents/Resources/HelveticaNeueDeskInterface-Bold.ttf"), NULL), kCTFontManagerScopeProcess, &error);
    CTFontManagerRegisterFontsForURL(CFURLCreateWithString(NULL, CFSTR("/private/var/ammonia/core/tweaks/libBackToCatalina/BTC_VisualStyle.bundle/Contents/Resources/HelveticaNeueDeskInterface-MediumP4.ttf"), NULL), kCTFontManagerScopeProcess, &error);
    CTFontManagerRegisterFontsForURL(CFURLCreateWithString(NULL, CFSTR("/private/var/ammonia/core/tweaks/libBackToCatalina/BTC_VisualStyle.bundle/Contents/Resources/HelveticaNeueDeskInterface-Regular.ttf"), NULL), kCTFontManagerScopeProcess, &error);
    CTFontManagerRegisterFontsForURL(CFURLCreateWithString(NULL, CFSTR("/private/var/ammonia/core/tweaks/libBackToCatalina/BTC_VisualStyle.bundle/Contents/Resources/HelveticaNeueDeskInterface-Light.ttf"), NULL), kCTFontManagerScopeProcess, &error);
    CTFontManagerRegisterFontsForURL(CFURLCreateWithString(NULL, CFSTR("/private/var/ammonia/core/tweaks/libBackToCatalina/BTC_VisualStyle.bundle/Contents/Resources/HelveticaNeueDeskInterface-Thin.ttf"), NULL), kCTFontManagerScopeProcess, &error);

    DobbyHook(DobbySymbolResolver(NULL, "__ZN17TDescriptorSource33ShouldSubstituteInvisibleFontNameEPK10__CFString"), ShouldSubstituteInvisibleFontNameNew, (void**)&ShouldSubstituteInvisibleFontNameOld);
    
}
#endif
