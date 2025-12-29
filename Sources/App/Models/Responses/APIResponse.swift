import Vapor

struct APIResponse<T: Content>: Content {
    let code: Int
    let message: String
    let data: T?

    init(code: Int = 0, message: String = "success", data: T? = nil) {
        self.code = code
        self.message = message
        self.data = data
    }
}
