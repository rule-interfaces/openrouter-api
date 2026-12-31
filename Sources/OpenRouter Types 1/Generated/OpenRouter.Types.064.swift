public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicToolUsesTrigger: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicToolUsesTrigger.TypeValue
        public var value: Int64

        public init(value: Int64) {
            self.value = value
            self.type = .toolUses
        }

        private init(type: OpenRouter.AnthropicToolUsesTrigger.TypeValue, value: Int64) {
            self.type = type
            self.value = value
        }
    }
}

extension OpenRouter.AnthropicToolUsesTrigger.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolUsesTrigger {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolUses = "tool_uses"
    }
}
