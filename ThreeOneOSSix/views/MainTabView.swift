import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            GamesHomeView()
                .tabItem { Label("Games", systemImage: "gamecontroller") }
            SettingsView()
                .tabItem { Label("Settings", systemImage: "gearshape") }
        }
        .preferredColorScheme(.dark)
    }
}

struct GamesHomeView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                ATHTheme.midnight.ignoresSafeArea()
                VStack(spacing: 20) {
                    Text("ATH FLUX")
                        .font(.system(size: 28, weight: .black, design: .rounded))
                        .foregroundStyle(ATHTheme.lightGreen)
                        .padding(.top, 20)

                    NavigationLink {
                        FileBrowserView(game: "Free Fire", bundleID: "com.dts.freefireth")
                    } label: {
                        GameCard(title: "Free Fire", subtitle: "com.dts.freefireth")
                    }

                    NavigationLink {
                        FileBrowserView(game: "Free Fire Max", bundleID: "com.dts.freefiremax")
                    } label: {
                        GameCard(title: "Free Fire Max", subtitle: "com.dts.freefiremax")
                    }

                    Spacer()
                }
                .padding(.horizontal)
            }
            .navigationTitle("")
            .navigationBarHidden(true)
        }
    }
}

struct GameCard: View {
    let title: String
    let subtitle: String

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.system(size: 12, weight: .medium, design: .monospaced))
                    .foregroundStyle(ATHTheme.muted)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .foregroundStyle(ATHTheme.green)
        }
        .padding(18)
        .background(Color.white.opacity(0.05))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(ATHTheme.green.opacity(0.3), lineWidth: 1)
        )
    }
}

struct FileBrowserPlaceholder: View {
    let game: String

    var body: some View {
        ZStack {
            ATHTheme.midnight.ignoresSafeArea()
            VStack(spacing: 16) {
                Text(game)
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                    .foregroundStyle(ATHTheme.lightGreen)
                Text("Container access via sandbox escape\n(worse_query / hotd0g)")
                    .multilineTextAlignment(.center)
                    .foregroundStyle(ATHTheme.muted)
                Text("Documents • Library • Cache • Preferences")
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(.white.opacity(0.7))
                    .padding(.top, 8)
            }
            .padding()
        }
        .navigationTitle(game)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                ATHTheme.midnight.ignoresSafeArea()
                List {
                    Section("Maintenance") {
                        Text("https://ath-flux-control.rasedog.workers.dev")
                            .font(.system(size: 12, design: .monospaced))
                        Text("Status: Ready")
                    }
                    Section("About") {
                        Text("ATH FLUX")
                        Text("Bundle: com.ath.flux.ios")
                    }
                }
                .scrollContentBackground(.hidden)
            }
            .navigationTitle("Settings")
        }
    }
}
