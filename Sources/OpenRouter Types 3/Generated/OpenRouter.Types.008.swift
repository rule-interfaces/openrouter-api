public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechStreamEvent: Hashable, Sendable, JSON.Coded {
        public var type: OpenRouter.SpeechStreamEvent.TypeValue
        public var audio: IETF.RFC.`4648`.Base64.Bytes?
        public var words: [OpenRouter.SpeechStreamTiming]?
        public var characters: [OpenRouter.SpeechStreamTiming]?
        public var mediaType: String?
        public var usage: OpenRouter.SpeechStreamEvent.Usage?

        public init(
            type: OpenRouter.SpeechStreamEvent.TypeValue,
            audio: IETF.RFC.`4648`.Base64.Bytes? = nil,
            words: [OpenRouter.SpeechStreamTiming]? = nil,
            characters: [OpenRouter.SpeechStreamTiming]? = nil,
            mediaType: String? = nil,
            usage: OpenRouter.SpeechStreamEvent.Usage? = nil
        ) {
            self.type = type
            self.audio = audio
            self.words = words
            self.characters = characters
            self.mediaType = mediaType
            self.usage = usage
        }
    }
}

extension OpenRouter.SpeechStreamEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "speech.audio.delta": .speechAudioDelta
            case "speech.timestamps.delta": .speechTimestampsDelta
            case "speech.audio.done": .speechAudioDone
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .speechAudioDelta: "speech.audio.delta"
        case .speechTimestampsDelta: "speech.timestamps.delta"
        case .speechAudioDone: "speech.audio.done"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension OpenRouter.SpeechStreamEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case speechAudioDelta
        case speechTimestampsDelta
        case speechAudioDone
        case error
        case other(String)
    }
}

extension OpenRouter.SpeechStreamEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputCharacters: Int64?

        public init(inputCharacters: Int64? = nil) {
            self.inputCharacters = inputCharacters
        }
    }
}
