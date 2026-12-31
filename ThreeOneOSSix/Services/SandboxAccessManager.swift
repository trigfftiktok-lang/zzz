import Foundation

/// Auto-selects sandbox escape route based on iOS version,
/// matching WQFiles behavior (kolbicz/WQFiles).
///
/// Routes:
/// - worse_query : iOS 26.0–26.7.x, iOS 27.0–27.3 beta 1 (needs App Group)
/// - hotd0g      : iOS 15–18, iOS 27.3 beta 2+, and fallback everywhere else
///
/// Automatic mode prefers worse_query where available, falls back to hotd0g.
enum SandboxRoute: String {
    case automatic
    case worseQuery
    case hotd0g
    case preferHotd0g
}

final class SandboxAccessManager {
    static let shared = SandboxAccessManager()

    private(set) var currentRoute: SandboxRoute = .automatic
    private(set) var activeEscape: String = "none"

    private init() {
        detectAndSelectRoute()
    }

    /// Call once at launch. Logs the chosen route.
    func detectAndSelectRoute() {
        let os = ProcessInfo.processInfo.operatingSystemVersion
        let major = os.majorVersion
        let minor = os.minorVersion
        let patch = os.patchVersion

        let hasAppGroup = hasAppGroupEntitlement()
        let isPatchedWorseQuery = (major == 27 && minor >= 3) || (major == 27 && minor == 3 && patch >= 2)

        if major < 26 {
            // iOS 15–18: only hotd0g
            activeEscape = "hotd0g"
            currentRoute = .hotd0g
        } else if isPatchedWorseQuery {
            // iOS 27.3 beta 2+: worse_query patched → hotd0g
            activeEscape = "hotd0g"
            currentRoute = .hotd0g
        } else if major >= 26 && hasAppGroup {
            // iOS 26 / 27.0–27.3b1 with App Group → worse_query
            activeEscape = "worse_query"
            currentRoute = .worseQuery
        } else {
            // Fallback
            activeEscape = "hotd0g"
            currentRoute = .hotd0g
        }

        print("[ATH FLUX] iOS \(major).\(minor).\(patch) → route: \(activeEscape) (AppGroup: \(hasAppGroup))")
    }

    /// Placeholder for real container access.
    /// Wire actual worse_query (from forcequitOS) or hotd0g (from lostfnm) here.
    func openContainer(bundleID: String, relativePath: String = "") -> URL? {
        // TODO: Implement using the selected escape.
        // For worse_query: use App Group token + query flags.
        // For hotd0g: use Siri Shortcuts XPC / FileProvider carrier.
        print("[ATH FLUX] openContainer \(bundleID)/\(relativePath) via \(activeEscape)")
        return nil
    }

    private func hasAppGroupEntitlement() -> Bool {
        // Check if the signed app has an App Group (required for worse_query).
        // In production, inspect the entitlements or try the group container.
        let groupID = "group.com.ath.flux.ios"
        return FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: groupID) != nil
    }
}
