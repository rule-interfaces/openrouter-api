public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicAdvisorMessageUsageIteration: Hashable, Sendable, JSON.Coded {
        public var model: String
        public let type: OpenRouter.AnthropicAdvisorMessageUsageIteration.TypeValue
        public var cacheCreation: OpenRouter.AnthropicIterationCacheCreation?
        public var cacheCreationInputTokens: Int64?
        public var cacheReadInputTokens: Int64?
        public var inputTokens: Int64?
        public var outputTokens: Int64?

        public init(
            model: String,
            cacheCreation: OpenRouter.AnthropicIterationCacheCreation? = nil,
            cacheCreationInputTokens: Int64? = nil,
            cacheReadInputTokens: Int64? = nil,
            inputTokens: Int64? = nil,
            outputTokens: Int64? = nil
        ) {
            self.model = model
            self.cacheCreation = cacheCreation
            self.cacheCreationInputTokens = cacheCreationInputTokens
            self.cacheReadInputTokens = cacheReadInputTokens
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.type = .advisorMessage
        }

        private init(
            model: String,
            type: OpenRouter.AnthropicAdvisorMessageUsageIteration.TypeValue,
            cacheCreation: OpenRouter.AnthropicIterationCacheCreation?,
            cacheCreationInputTokens: Int64?,
            cacheReadInputTokens: Int64?,
            inputTokens: Int64?,
            outputTokens: Int64?
        ) {
            self.model = model
            self.type = type
            self.cacheCreation = cacheCreation
            self.cacheCreationInputTokens = cacheCreationInputTokens
            self.cacheReadInputTokens = cacheReadInputTokens
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
        }
    }
}

extension OpenRouter.AnthropicAdvisorMessageUsageIteration.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicAdvisorMessageUsageIteration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case advisorMessage = "advisor_message"
    }
}
