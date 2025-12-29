import Vapor

func routes(_ app: Application) throws {
    // API v1 路由群組
    let api = app.grouped("api", "v1")

    // 註冊 Controllers
    try api.register(collection: VersionController())
    try api.register(collection: SpeedTestController())
}
