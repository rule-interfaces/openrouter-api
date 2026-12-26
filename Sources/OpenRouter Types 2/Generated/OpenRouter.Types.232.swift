public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechEnumParameter: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.SpeechEnumParameter.TypeValue
        public var values: [String]

        public init(values: [String]) {
            self.values = values
            self.type = .`enum`
        }

        private init(type: OpenRouter.SpeechEnumParameter.TypeValue, values: [String]) {
            self.type = type
            self.values = values
        }
    }
}

extension OpenRouter.SpeechEnumParameter.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechEnumParameter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}
