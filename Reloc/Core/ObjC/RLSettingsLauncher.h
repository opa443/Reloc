#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// Opens Settings deep links that iOS classifies as "sensitive".
///
/// Since iOS 10, `-[UIApplication openURL:]` refuses `prefs:` URLs from
/// ordinary apps (LaunchServices error -10814): the completion handler
/// reports failure and callers end up falling back to the app's own
/// Settings page instead of the requested system page. The private
/// `LSApplicationWorkspace` sensitive-URL channel is the route system
/// components themselves use for these links, and is what this launcher
/// wraps. This app is distributed outside the App Store (self-signed),
/// so using this non-public API carries no review implications.
@interface RLSettingsLauncher : NSObject

/// Opens Privacy ▸ Location Services via
/// `Prefs:root=Privacy&path=LOCATION` (the capital-`Prefs` form the
/// sensitive-URL channel expects). Returns YES when LaunchServices
/// accepted the URL; NO when the channel is unavailable or refused,
/// in which case the caller should use its public-URL fallbacks.
+ (BOOL)openLocationServicesSettings;

@end

NS_ASSUME_NONNULL_END
