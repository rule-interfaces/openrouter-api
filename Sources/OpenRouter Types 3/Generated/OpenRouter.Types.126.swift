public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.InputAudio.TypeValue
        public var audioUrl: String?
        public var format: OpenRouter.ResponsesInputAudioFormat?
        public var inputAudio: OpenRouter.InputAudio.InputAudioValue?

        public init(audioUrl: String? = nil, format: OpenRouter.ResponsesInputAudioFormat? = nil, inputAudio: OpenRouter.InputAudio.InputAudioValue? = nil) {
            self.audioUrl = audioUrl
            self.format = format
            self.inputAudio = inputAudio
            self.type = .inputAudio
        }

        private init(type: OpenRouter.InputAudio.TypeValue, audioUrl: String?, format: OpenRouter.ResponsesInputAudioFormat?, inputAudio: OpenRouter.InputAudio.InputAudioValue?) {
            self.type = type
            self.audioUrl = audioUrl
            self.format = format
            self.inputAudio = inputAudio
        }
    }
}

extension OpenRouter.InputAudio.InputAudioValue.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mp3": .mp3
            case "wav": .wav
            case "m4a": .m4a
            case "mp4": .mp4
            case "webm": .webm
            case "ogg": .ogg
            case "pcm": .pcm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mp3: "mp3"
        case .wav: "wav"
        case .m4a: "m4a"
        case .mp4: "mp4"
        case .webm: "webm"
        case .ogg: "ogg"
        case .pcm: "pcm"
        case .other(let value): value
        }
    }
}

extension OpenRouter.InputAudio.InputAudioValue {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mp3
        case wav
        case m4a
        case mp4
        case webm
        case ogg
        case pcm
        case other(String)
    }
}

extension OpenRouter.InputAudio.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.InputAudio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudioValue: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var format: OpenRouter.InputAudio.InputAudioValue.Format
        public var sampleRate: JSON?

        public init(data: String, format: OpenRouter.InputAudio.InputAudioValue.Format, sampleRate: JSON? = nil) {
            self.data = data
            self.format = format
            self.sampleRate = sampleRate
        }
    }
}

extension OpenRouter.InputAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}
