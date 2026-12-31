public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUnknownUsageIteration: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var cacheCreation: OpenRouter.AnthropicIterationCacheCreation?
        public var cacheCreationInputTokens: Int64?
        public var cacheReadInputTokens: Int64?
        public var inputTokens: Int64?
        public var outputTokens: Int64?

        public init(
            type: String,
            cacheCreation: OpenRouter.AnthropicIterationCacheCreation? = nil,
            cacheCreationInputTokens: Int64? = nil,
            cacheReadInputTokens: Int64? = nil,
            inputTokens: Int64? = nil,
            outputTokens: Int64? = nil
        ) {
            self.type = type
            self.cacheCreation = cacheCreation
            self.cacheCreationInputTokens = cacheCreationInputTokens
            self.cacheReadInputTokens = cacheReadInputTokens
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
        }
    }
}
