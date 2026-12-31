public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechVoiceParameter: Hashable, Sendable, JSON.Coded {
        public var type: OpenRouter.SpeechVoiceParameter.TypeValue
        public var references: String?
        public var values: [String]?

        public init(type: OpenRouter.SpeechVoiceParameter.TypeValue, references: String? = nil, values: [String]? = nil) {
            self.type = type
            self.references = references
            self.values = values
        }
    }
}

extension OpenRouter.SpeechVoiceParameter.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enum": .`enum`
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`enum`: "enum"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension OpenRouter.SpeechVoiceParameter {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `enum`
        case unknown
        case other(String)
    }
}
