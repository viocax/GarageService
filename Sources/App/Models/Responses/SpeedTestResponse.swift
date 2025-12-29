import Vapor

struct SpeedCamera: Content {
    let id: String
    let lim: Int
    let lat: Double
    let lon: Double
    let dir: String
    let disc: String
}

struct SpeedTestResponse: Content {
    let speedCameras: [SpeedCamera]
}
