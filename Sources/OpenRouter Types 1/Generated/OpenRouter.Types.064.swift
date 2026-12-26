public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicInputTokensTrigger: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicInputTokensTrigger.TypeValue
        public var value: Int64

        public init(value: Int64) {
            self.value = value
            self.type = .inputTokens
        }

        private init(type: OpenRouter.AnthropicInputTokensTrigger.TypeValue, value: Int64) {
            self.type = type
            self.value = value
        }
    }
}

extension OpenRouter.AnthropicInputTokensTrigger.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicInputTokensTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputTokens = "input_tokens"
    }
}
