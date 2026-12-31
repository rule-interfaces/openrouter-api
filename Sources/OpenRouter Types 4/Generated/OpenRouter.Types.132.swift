public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReadResult: Hashable, Sendable, JSON.Coded {
        public var audio: OpenRouter.VideoReadResult.Audio?
        public var frames: [OpenRouter.VideoReadResult.Frames]?
        public var promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint?
        @Rest
        public var additional: [String: JSON]

        public init(
            audio: OpenRouter.VideoReadResult.Audio? = nil,
            frames: [OpenRouter.VideoReadResult.Frames]? = nil,
            promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.audio = audio
            self.frames = frames
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.additional = additional
        }
    }
}

extension OpenRouter.VideoReadResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var audioUrl: String
        public var startSeconds: Double
        @Rest
        public var additional: [String: JSON]

        public init(audioUrl: String, startSeconds: Double, additional: [String: JSON] = [:]) {
            self.audioUrl = audioUrl
            self.startSeconds = startSeconds
            self.additional = additional
        }
    }
}

extension OpenRouter.VideoReadResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Frames: Hashable, Sendable, JSON.Coded {
        public var imageUrl: String
        public var timestampSeconds: Double
        @Rest
        public var additional: [String: JSON]

        public init(imageUrl: String, timestampSeconds: Double, additional: [String: JSON] = [:]) {
            self.imageUrl = imageUrl
            self.timestampSeconds = timestampSeconds
            self.additional = additional
        }
    }
}
