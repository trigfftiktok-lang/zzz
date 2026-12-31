import Foundation
import Combine

@MainActor
final class MaintenanceManager: ObservableObject {
    @Published var isMaintenanceMode = false
    @Published var notice: String?
    @Published var lastSync: Date?

    private let baseURL = "https://ath-flux-control.rasedog.workers.dev"

    func startSync() {
        Task {
            await sync()
        }
    }

    private func sync() async {
        guard let url = URL(string: "\(baseURL)/api/device/sync") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        // TODO: add device token / registration body
        do {
            let (_, response) = try await URLSession.shared.data(for: request)
            if let http = response as? HTTPURLResponse, http.statusCode == 200 {
                lastSync = Date()
                // Parse maintenance status from JSON when backend is ready
            }
        } catch {
            print("[ATH FLUX] maintenance sync failed: \(error.localizedDescription)")
        }
    }
}