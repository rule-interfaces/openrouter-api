public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatContentVideo: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ChatContentVideo.TypeValue
        public var videoUrl: OpenRouter.ChatContentVideoInput

        public init(videoUrl: OpenRouter.ChatContentVideoInput) {
            self.videoUrl = videoUrl
            self.type = .videoUrl
        }

        private init(type: OpenRouter.ChatContentVideo.TypeValue, videoUrl: OpenRouter.ChatContentVideoInput) {
            self.type = type
            self.videoUrl = videoUrl
        }
    }
}

extension OpenRouter.ChatContentVideo.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatContentVideo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoUrl = "video_url"
    }
}
