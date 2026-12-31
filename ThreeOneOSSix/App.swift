import SwiftUI

@main
struct ATHFluxApp: App {
    @StateObject private var licenseManager = LicenseManager()
    @StateObject private var maintenanceManager = MaintenanceManager()

    init() {
        SandboxAccessManager.shared.detectAndSelectRoute()
    }

    var body: some Scene {
        WindowGroup {
            if licenseManager.isUnlocked {
                MainTabView()
                    .environmentObject(licenseManager)
                    .environmentObject(maintenanceManager)
                    .onAppear {
                        maintenanceManager.startSync()
                    }
            } else {
                ATHFluxLoginView(manager: licenseManager)
            }
        }
    }
}
