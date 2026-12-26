public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct STTWord: Hashable, Sendable, JSON.Coded {
        public var end: Double
        public var start: Double
        public var word: String
        public var channel: Int64?
        public var confidence: Double?
        public var speaker: Int64?
        public var speakerLabel: String?
        public var type: OpenRouter.STTWord.TypeValue?

        public init(
            end: Double,
            start: Double,
            word: String,
            channel: Int64? = nil,
            confidence: Double? = nil,
            speaker: Int64? = nil,
            speakerLabel: String? = nil,
            type: OpenRouter.STTWord.TypeValue? = nil
        ) {
            self.end = end
            self.start = start
            self.word = word
            self.channel = channel
            self.confidence = confidence
            self.speaker = speaker
            self.speakerLabel = speakerLabel
            self.type = type
        }
    }
}

extension OpenRouter.STTWord.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "word": .word
            case "audio_event": .audioEvent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .word: "word"
        case .audioEvent: "audio_event"
        case .other(let value): value
        }
    }
}

extension OpenRouter.STTWord {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case word
        case audioEvent
        case other(String)
    }
}
