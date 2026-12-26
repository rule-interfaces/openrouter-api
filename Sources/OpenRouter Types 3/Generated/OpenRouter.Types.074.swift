public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatUsage: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var completionTokensDetails: OpenRouter.ChatUsage.CompletionTokensDetails?
        public var cost: Double?
        public var costDetails: OpenRouter.CostDetails?
        public var deferredToolsDetails: OpenRouter.DeferredToolsDetails?
        public var isByok: Bool?
        public var promptTokensDetails: OpenRouter.ChatUsage.PromptTokensDetails?
        public var serverToolUseDetails: OpenRouter.ServerToolUseDetails?

        public init(
            completionTokens: Int64,
            promptTokens: Int64,
            totalTokens: Int64,
            completionTokensDetails: OpenRouter.ChatUsage.CompletionTokensDetails? = nil,
            cost: Double? = nil,
            costDetails: OpenRouter.CostDetails? = nil,
            deferredToolsDetails: OpenRouter.DeferredToolsDetails? = nil,
            isByok: Bool? = nil,
            promptTokensDetails: OpenRouter.ChatUsage.PromptTokensDetails? = nil,
            serverToolUseDetails: OpenRouter.ServerToolUseDetails? = nil
        ) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
            self.completionTokensDetails = completionTokensDetails
            self.cost = cost
            self.costDetails = costDetails
            self.deferredToolsDetails = deferredToolsDetails
            self.isByok = isByok
            self.promptTokensDetails = promptTokensDetails
            self.serverToolUseDetails = serverToolUseDetails
        }
    }
}

extension OpenRouter.ChatUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionTokensDetails: Hashable, Sendable, JSON.Coded {
        public var acceptedPredictionTokens: Int64?
        public var audioTokens: Int64?
        public var reasoningTokens: Int64?
        public var rejectedPredictionTokens: Int64?

        public init(acceptedPredictionTokens: Int64? = nil, audioTokens: Int64? = nil, reasoningTokens: Int64? = nil, rejectedPredictionTokens: Int64? = nil) {
            self.acceptedPredictionTokens = acceptedPredictionTokens
            self.audioTokens = audioTokens
            self.reasoningTokens = reasoningTokens
            self.rejectedPredictionTokens = rejectedPredictionTokens
        }
    }
}

extension OpenRouter.ChatUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptTokensDetails: Hashable, Sendable, JSON.Coded {
        public var audioTokens: Int64?
        public var cacheWriteTokens: Int64?
        public var cacheWriteTokensDetails: OpenRouter.CacheWriteTokensDetails?
        public var cachedTokens: Int64?
        public var videoTokens: Int64?

        public init(
            audioTokens: Int64? = nil,
            cacheWriteTokens: Int64? = nil,
            cacheWriteTokensDetails: OpenRouter.CacheWriteTokensDetails? = nil,
            cachedTokens: Int64? = nil,
            videoTokens: Int64? = nil
        ) {
            self.audioTokens = audioTokens
            self.cacheWriteTokens = cacheWriteTokens
            self.cacheWriteTokensDetails = cacheWriteTokensDetails
            self.cachedTokens = cachedTokens
            self.videoTokens = videoTokens
        }
    }
}
