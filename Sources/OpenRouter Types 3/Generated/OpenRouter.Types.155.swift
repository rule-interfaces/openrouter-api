public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LegacyChatContentVideo: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.LegacyChatContentVideo.TypeValue
        public var videoUrl: OpenRouter.LegacyChatContentVideoInput

        public init(videoUrl: OpenRouter.LegacyChatContentVideoInput) {
            self.videoUrl = videoUrl
            self.type = .inputVideo
        }

        private init(type: OpenRouter.LegacyChatContentVideo.TypeValue, videoUrl: OpenRouter.LegacyChatContentVideoInput) {
            self.type = type
            self.videoUrl = videoUrl
        }
    }
}

extension OpenRouter.LegacyChatContentVideo.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.LegacyChatContentVideo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputVideo = "input_video"
    }
}
