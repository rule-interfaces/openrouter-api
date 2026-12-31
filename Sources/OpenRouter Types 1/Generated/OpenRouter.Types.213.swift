public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicRedactedThinkingBlock: Hashable, Sendable, JSON.Coded {
        public var data: String
        public let type: OpenRouter.AnthropicRedactedThinkingBlock.TypeValue

        public init(data: String) {
            self.data = data
            self.type = .redactedThinking
        }

        private init(data: String, type: OpenRouter.AnthropicRedactedThinkingBlock.TypeValue) {
            self.data = data
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicRedactedThinkingBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicRedactedThinkingBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redactedThinking = "redacted_thinking"
    }
}
