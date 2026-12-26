public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentPartVideo: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ContentPartVideo.TypeValue
        public var videoUrl: OpenRouter.ContentPartVideo.VideoUrl

        public init(videoUrl: OpenRouter.ContentPartVideo.VideoUrl) {
            self.videoUrl = videoUrl
            self.type = .videoUrl
        }

        private init(type: OpenRouter.ContentPartVideo.TypeValue, videoUrl: OpenRouter.ContentPartVideo.VideoUrl) {
            self.type = type
            self.videoUrl = videoUrl
        }
    }
}

extension OpenRouter.ContentPartVideo.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContentPartVideo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoUrl = "video_url"
    }
}

extension OpenRouter.ContentPartVideo {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoUrl: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}
