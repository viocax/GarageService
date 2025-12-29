import Vapor

struct SpeedTestController: RouteCollection {
    func boot(routes: RoutesBuilder) throws {
        let speedtest = routes.grouped("speedtest")

        speedtest.get("servers", use: getServers)
    }

    // MARK: - Handlers

    @Sendable
    func getServers(req: Request) async throws -> Response {
        // TODO: 實作取得測速資料邏輯
        throw Abort(.notImplemented)
    }
}
