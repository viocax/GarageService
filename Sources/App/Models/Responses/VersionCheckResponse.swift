import Vapor

struct VersionCheckResponse: Content {
    let forceUpdate: Bool
    let latestVersion: String
    let updateUrl: String
    let releaseNotes: String?
}
