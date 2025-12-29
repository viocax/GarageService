import Vapor

struct VersionCheckRequest: Content {
    let version: String
    let platform: String
}
