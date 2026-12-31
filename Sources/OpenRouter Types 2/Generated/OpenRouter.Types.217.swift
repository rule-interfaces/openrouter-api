public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechUnknownParameter: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.SpeechUnknownParameter.TypeValue

        public init() {
            self.type = .unknown
        }

        private init(type: OpenRouter.SpeechUnknownParameter.TypeValue) {
            self.type = type
        }
    }
}

extension OpenRouter.SpeechUnknownParameter.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechUnknownParameter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case unknown
    }
}
