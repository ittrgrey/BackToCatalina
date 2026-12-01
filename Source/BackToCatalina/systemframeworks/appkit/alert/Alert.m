#include "../../../shared/CommonDef.h"
#include "../../../shared/ZKSwizzle.h"
#include <AppKit/AppKit.h>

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

