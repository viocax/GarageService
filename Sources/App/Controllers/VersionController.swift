import Vapor

struct VersionController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let version = routes.grouped("version")

        version.post("check", use: checkVersion)
    }

    // MARK: - Handlers

    @Sendable
    func checkVersion(req: Request) async throws -> Response {
        // TODO: 實作版本檢查邏輯
        throw Abort(.notImplemented)
    }
}
