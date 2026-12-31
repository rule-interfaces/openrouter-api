public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechInputReferenceVideo: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.SpeechInputReferenceVideo.TypeValue
        public var videoUrl: OpenRouter.SpeechInputReferenceVideoInput

        public init(videoUrl: OpenRouter.SpeechInputReferenceVideoInput) {
            self.videoUrl = videoUrl
            self.type = .videoUrl
        }

        private init(type: OpenRouter.SpeechInputReferenceVideo.TypeValue, videoUrl: OpenRouter.SpeechInputReferenceVideoInput) {
            self.type = type
            self.videoUrl = videoUrl
        }
    }
}

extension OpenRouter.SpeechInputReferenceVideo.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechInputReferenceVideo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoUrl = "video_url"
    }
}
