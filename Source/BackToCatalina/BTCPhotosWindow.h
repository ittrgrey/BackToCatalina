#import <AppKit/AppKit.h>
#import "CommonDef.h"

static inline BOOL BTCIsPhotosMainWindow(NSWindow *window) {
    return isPhotos && isTahoeOrLater &&
        [window.windowController isKindOfClass:NSClassFromString(@"IPXMainWindowController")];
}
