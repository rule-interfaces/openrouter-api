public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicThinkingTurns: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicThinkingTurns.TypeValue
        public var value: Int64

        public init(value: Int64) {
            self.value = value
            self.type = .thinkingTurns
        }

        private init(type: OpenRouter.AnthropicThinkingTurns.TypeValue, value: Int64) {
            self.type = type
            self.value = value
        }
    }
}

extension OpenRouter.AnthropicThinkingTurns.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicThinkingTurns {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case thinkingTurns = "thinking_turns"
    }
}
