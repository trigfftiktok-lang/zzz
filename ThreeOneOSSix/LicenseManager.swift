import Foundation
import Combine

@MainActor
final class LicenseManager: ObservableObject {
    @Published var isUnlocked = false
    @Published var isBusy = false
    @Published var errorMessage: String?

    private let sdk = ATHAPILicenseSDK()

    func verify(key: String) {
        let trimmed = key.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        isBusy = true
        errorMessage = nil

        sdk.verify(licenseKey: trimmed) { [weak self] result in
            Task { @MainActor in
                guard let self else { return }
                self.isBusy = false
                switch result {
                case .success:
                    self.isUnlocked = true
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                    self.isUnlocked = false
                }
            }
        }
    }
}
