import SwiftUI

struct FileBrowserView: View {
    let game: String
    let bundleID: String

    @State private var folders: [ContainerFolder] = [
        .init(name: "Documents", path: "Documents", size: "—", modified: "—"),
        .init(name: "Library", path: "Library", size: "—", modified: "—"),
        .init(name: "Cache", path: "Library/Caches", size: "—", modified: "—"),
        .init(name: "Preferences", path: "Library/Preferences", size: "—", modified: "—")
    ]

    var body: some View {
        ZStack {
            ATHTheme.midnight.ignoresSafeArea()
            List {
                Section("Container — \(bundleID)") {
                    Text("Access via: \(SandboxAccessManager.shared.activeEscape)")
                        .font(.system(size: 12, design: .monospaced))
                        .foregroundStyle(ATHTheme.lightGreen)
                    ForEach(folders) { folder in
                        NavigationLink {
                            FolderPlaceholderView(folder: folder)
                        } label: {
                            HStack {
                                Image(systemName: "folder.fill")
                                    .foregroundStyle(ATHTheme.green)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(folder.name)
                                        .foregroundStyle(.white)
                                    Text(folder.path)
                                        .font(.system(size: 11, design: .monospaced))
                                        .foregroundStyle(ATHTheme.muted)
                                }
                            }
                        }
                    }
                }

                Section("Feature Files") {
                    ForEach(FeatureCategory.allCases) { category in
                        HStack {
                            Image(systemName: "doc.fill")
                                .foregroundStyle(ATHTheme.lightGreen)
                            Text(category.rawValue)
                                .foregroundStyle(.white)
                            Spacer()
                            Text("Cloudflare")
                                .font(.system(size: 11))
                                .foregroundStyle(ATHTheme.muted)
                        }
                    }
                }
            }
            .scrollContentBackground(.hidden)
        }
        .navigationTitle(game)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct FolderPlaceholderView: View {
    let folder: ContainerFolder

    var body: some View {
        ZStack {
            ATHTheme.midnight.ignoresSafeArea()
            VStack(spacing: 12) {
                Image(systemName: "folder")
                    .font(.system(size: 48))
                    .foregroundStyle(ATHTheme.green)
                Text(folder.name)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.white)
                Text("Sandbox escape path:\n\(folder.path)")
                    .font(.system(size: 13, design: .monospaced))
                    .multilineTextAlignment(.center)
                    .foregroundStyle(ATHTheme.muted)
                Text("worse_query / hotd0g integration pending")
                    .font(.system(size: 12))
                    .foregroundStyle(.orange)
                    .padding(.top, 8)
            }
            .padding()
        }
        .navigationTitle(folder.name)
    }
}
