import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicIterationCacheCreation: Hashable, Sendable, JSON.Coded {
        @Named("ephemeral_1h_input_tokens")
        public var ephemeral1HInputTokens: Int64?
        @Named("ephemeral_5m_input_tokens")
        public var ephemeral5MInputTokens: Int64?

        public init(ephemeral1HInputTokens: Int64? = nil, ephemeral5MInputTokens: Int64? = nil) {
            self.ephemeral1HInputTokens = ephemeral1HInputTokens
            self.ephemeral5MInputTokens = ephemeral5MInputTokens
        }
    }
}
