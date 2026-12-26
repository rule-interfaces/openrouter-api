public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicMessageUsageIteration: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicMessageUsageIteration.TypeValue
        public var cacheCreation: OpenRouter.AnthropicIterationCacheCreation?
        public var cacheCreationInputTokens: Int64?
        public var cacheReadInputTokens: Int64?
        public var inputTokens: Int64?
        public var outputTokens: Int64?
        public var model: String?

        public init(
            cacheCreation: OpenRouter.AnthropicIterationCacheCreation? = nil,
            cacheCreationInputTokens: Int64? = nil,
            cacheReadInputTokens: Int64? = nil,
            inputTokens: Int64? = nil,
            outputTokens: Int64? = nil,
            model: String? = nil
        ) {
            self.cacheCreation = cacheCreation
            self.cacheCreationInputTokens = cacheCreationInputTokens
            self.cacheReadInputTokens = cacheReadInputTokens
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.model = model
            self.type = .message
        }

        private init(
            type: OpenRouter.AnthropicMessageUsageIteration.TypeValue,
            cacheCreation: OpenRouter.AnthropicIterationCacheCreation?,
            cacheCreationInputTokens: Int64?,
            cacheReadInputTokens: Int64?,
            inputTokens: Int64?,
            outputTokens: Int64?,
            model: String?
        ) {
            self.type = type
            self.cacheCreation = cacheCreation
            self.cacheCreationInputTokens = cacheCreationInputTokens
            self.cacheReadInputTokens = cacheReadInputTokens
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.model = model
        }
    }
}

extension OpenRouter.AnthropicMessageUsageIteration.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicMessageUsageIteration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}
