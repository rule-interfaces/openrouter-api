public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIResponsesRefusalContent: Hashable, Sendable, JSON.Coded {
        public var refusal: String
        public let type: OpenRouter.OpenAIResponsesRefusalContent.TypeValue

        public init(refusal: String) {
            self.refusal = refusal
            self.type = .refusal
        }

        private init(refusal: String, type: OpenRouter.OpenAIResponsesRefusalContent.TypeValue) {
            self.refusal = refusal
            self.type = type
        }
    }
}

extension OpenRouter.OpenAIResponsesRefusalContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIResponsesRefusalContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refusal
    }
}
