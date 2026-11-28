#import "RLSettingsLauncher.h"

#import <objc/message.h>

@implementation RLSettingsLauncher

+ (BOOL)openLocationServicesSettings {
    NSURL *url = [NSURL URLWithString:@"Prefs:root=Privacy&path=LOCATION"];
    if (url == nil) {
        return NO;
    }

    Class workspaceClass = NSClassFromString(@"LSApplicationWorkspace");
    if (workspaceClass == nil) {
        return NO;
    }

    SEL defaultWorkspaceSelector = NSSelectorFromString(@"defaultWorkspace");
    SEL openSelector = NSSelectorFromString(@"openSensitiveURL:withOptions:");
    if (![workspaceClass respondsToSelector:defaultWorkspaceSelector]) {
        return NO;
    }

    id workspace = ((id (*)(id, SEL))objc_msgSend)(workspaceClass, defaultWorkspaceSelector);
    if (workspace == nil || ![workspace respondsToSelector:openSelector]) {
        return NO;
    }

    BOOL opened = ((BOOL (*)(id, SEL, NSURL *, id))objc_msgSend)(workspace, openSelector, url, nil);
    return opened;
}

@end
