import Vapor

enum APIErrorCode: Int {
    case success = 0
    case invalidParameters = 1001
    case serverError = 5000
}

struct APIError: AbortError {
    var status: HTTPResponseStatus
    var code: Int
    var reason: String

    static let invalidParameters = APIError(
        status: .badRequest,
        code: APIErrorCode.invalidParameters.rawValue,
        reason: "Invalid parameters"
    )

    static let serverError = APIError(
        status: .internalServerError,
        code: APIErrorCode.serverError.rawValue,
        reason: "Server error"
    )
}
