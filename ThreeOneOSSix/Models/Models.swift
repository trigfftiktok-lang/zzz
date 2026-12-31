import Foundation

enum FeatureCategory: String, CaseIterable, Identifiable {
    case document = "Document"
    case contentCache = "Content Cache"
    case compulsory = "Compulsory"
    case gameAssetBundle = "Game Asset Bundle"
    case avatar = "Avatar"

    var id: String { rawValue }
}

struct ContainerFolder: Identifiable {
    let id = UUID()
    let name: String
    let path: String
    let size: String
    let modified: String
}
