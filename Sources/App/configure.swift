import Vapor

func configure(_ app: Application) async throws {
    // Middleware 配置

    // 路由註冊
    try routes(app)
}
