import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchOutputReference: Hashable, Sendable, JSON.Coded {
        public var uri: String

        public init(uri: String) {
            self.uri = uri
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCacheCreation: Hashable, Sendable, JSON.Coded {
        @Named("ephemeral_1h_input_tokens")
        public var ephemeral1HInputTokens: Int64
        @Named("ephemeral_5m_input_tokens")
        public var ephemeral5MInputTokens: Int64

        public init(ephemeral1HInputTokens: Int64, ephemeral5MInputTokens: Int64) {
            self.ephemeral1HInputTokens = ephemeral1HInputTokens
            self.ephemeral5MInputTokens = ephemeral5MInputTokens
        }
    }
}
