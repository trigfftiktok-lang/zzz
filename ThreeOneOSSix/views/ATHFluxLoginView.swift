import SwiftUI

struct ATHFluxLoginView: View {
    @ObservedObject var manager: LicenseManager
    @State private var key = ""
    @FocusState private var keyFocused: Bool

    private var canSubmit: Bool {
        !key.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !manager.isBusy
    }

    var body: some View {
        ZStack {
            ATHTheme.midnight.ignoresSafeArea()
            LinearGradient(
                colors: [ATHTheme.deepGreen.opacity(0.84), .clear, Color.black.opacity(0.88)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 0) {
                    Spacer(minLength: 36)

                    Image(systemName: "bolt.shield.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 84, height: 84)
                        .foregroundStyle(ATHTheme.lightGreen)
                        .padding(.bottom, 8)

                    Text("ATH FLUX")
                        .font(.system(size: 30, weight: .black, design: .rounded))
                        .foregroundStyle(ATHTheme.lightGreen)
                        .padding(.top, 16)

                    Text("PREMIUM ACCESS")
                        .font(.system(size: 10, weight: .bold, design: .monospaced))
                        .foregroundStyle(ATHTheme.muted)
                        .padding(.top, 7)

                    VStack(alignment: .leading, spacing: 12) {
                        Text("LICENSE KEY")
                            .font(.system(size: 11, weight: .bold, design: .monospaced))
                            .foregroundStyle(ATHTheme.muted)

                        TextField("Enter license key", text: $key)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .focused($keyFocused)
                            .padding()
                            .background(Color.white.opacity(0.06))
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .foregroundStyle(.white)
                    }
                    .padding(.horizontal, 28)
                    .padding(.top, 36)

                    Button(action: {
                        manager.verify(key: key)
                    }) {
                        HStack {
                            if manager.isBusy {
                                ProgressView().tint(.black)
                            }
                            Text(manager.isBusy ? "VERIFYING..." : "UNLOCK")
                                .font(.system(size: 15, weight: .bold, design: .rounded))
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(canSubmit ? ATHTheme.green : ATHTheme.muted)
                        .foregroundStyle(.black)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .disabled(!canSubmit)
                    .padding(.horizontal, 28)
                    .padding(.top, 20)

                    if let error = manager.errorMessage {
                        Text(error)
                            .font(.system(size: 13, weight: .medium))
                            .foregroundStyle(.red)
                            .padding(.top, 16)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 28)
                    }

                    Spacer(minLength: 40)
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}
