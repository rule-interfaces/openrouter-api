public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicOutputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var thinkingTokens: Int64

        public init(thinkingTokens: Int64) {
            self.thinkingTokens = thinkingTokens
        }
    }
}
