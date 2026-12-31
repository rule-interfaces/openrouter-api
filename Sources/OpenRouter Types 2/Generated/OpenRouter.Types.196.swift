public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputVideo: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.InputVideo.TypeValue
        public var videoUrl: String
        public var endOffset: String?
        public var fps: Double?
        public var processing: OpenRouter.InputVideo.Processing?
        public var startOffset: String?

        public init(videoUrl: String, endOffset: String? = nil, fps: Double? = nil, processing: OpenRouter.InputVideo.Processing? = nil, startOffset: String? = nil) {
            self.videoUrl = videoUrl
            self.endOffset = endOffset
            self.fps = fps
            self.processing = processing
            self.startOffset = startOffset
            self.type = .inputVideo
        }

        private init(type: OpenRouter.InputVideo.TypeValue, videoUrl: String, endOffset: String?, fps: Double?, processing: OpenRouter.InputVideo.Processing?, startOffset: String?) {
            self.type = type
            self.videoUrl = videoUrl
            self.endOffset = endOffset
            self.fps = fps
            self.processing = processing
            self.startOffset = startOffset
        }
    }
}

extension OpenRouter.InputVideo.Processing {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agentic": .agentic
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentic: "agentic"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension OpenRouter.InputVideo.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.InputVideo {
    public enum Processing: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentic
        case `static`
        case other(String)
    }
}

extension OpenRouter.InputVideo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputVideo = "input_video"
    }
}
