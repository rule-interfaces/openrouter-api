public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicThinkingBlock: Hashable, Sendable, JSON.Coded {
        public var signature: String
        public var thinking: String
        public let type: OpenRouter.AnthropicThinkingBlock.TypeValue

        public init(signature: String, thinking: String) {
            self.signature = signature
            self.thinking = thinking
            self.type = .thinking
        }

        private init(signature: String, thinking: String, type: OpenRouter.AnthropicThinkingBlock.TypeValue) {
            self.signature = signature
            self.thinking = thinking
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicThinkingBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicThinkingBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case thinking
    }
}
