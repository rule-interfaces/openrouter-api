public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentPartAudio: Hashable, Sendable, JSON.Coded {
        public var audioUrl: OpenRouter.ContentPartAudio.AudioUrl
        public let type: OpenRouter.ContentPartAudio.TypeValue

        public init(audioUrl: OpenRouter.ContentPartAudio.AudioUrl) {
            self.audioUrl = audioUrl
            self.type = .audioUrl
        }

        private init(audioUrl: OpenRouter.ContentPartAudio.AudioUrl, type: OpenRouter.ContentPartAudio.TypeValue) {
            self.audioUrl = audioUrl
            self.type = type
        }
    }
}

extension OpenRouter.ContentPartAudio.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContentPartAudio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioUrl: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension OpenRouter.ContentPartAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case audioUrl = "audio_url"
    }
}
