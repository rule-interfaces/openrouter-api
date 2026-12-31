import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenerationUsage: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var cacheCreation: OpenRouter.AnthropicCacheCreation?
        public var completionTokensDetails: OpenRouter.ImageGenerationUsage.CompletionTokensDetails?
        public var cost: Double?
        public var costDetails: OpenRouter.CostDetails?
        public var isByok: Bool?
        public var iterations: [OpenRouter.AnthropicUsageIteration]?
        public var promptTokensDetails: OpenRouter.ImageGenerationUsage.PromptTokensDetails?
        public var serverToolUse: OpenRouter.ImageGenerationUsage.ServerToolUse?
        public var serviceTier: String?
        public var speed: OpenRouter.ImageGenerationUsage.Speed?

        public init(
            completionTokens: Int64,
            promptTokens: Int64,
            totalTokens: Int64,
            cacheCreation: OpenRouter.AnthropicCacheCreation? = nil,
            completionTokensDetails: OpenRouter.ImageGenerationUsage.CompletionTokensDetails? = nil,
            cost: Double? = nil,
            costDetails: OpenRouter.CostDetails? = nil,
            isByok: Bool? = nil,
            iterations: [OpenRouter.AnthropicUsageIteration]? = nil,
            promptTokensDetails: OpenRouter.ImageGenerationUsage.PromptTokensDetails? = nil,
            serverToolUse: OpenRouter.ImageGenerationUsage.ServerToolUse? = nil,
            serviceTier: String? = nil,
            speed: OpenRouter.ImageGenerationUsage.Speed? = nil
        ) {
            self.completionTokens = completionTokens
            self.promptTokens = promptTokens
            self.totalTokens = totalTokens
            self.cacheCreation = cacheCreation
            self.completionTokensDetails = completionTokensDetails
            self.cost = cost
            self.costDetails = costDetails
            self.isByok = isByok
            self.iterations = iterations
            self.promptTokensDetails = promptTokensDetails
            self.serverToolUse = serverToolUse
            self.serviceTier = serviceTier
            self.speed = speed
        }
    }
}

extension OpenRouter.ImageGenerationUsage.PromptTokensDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheWriteTokensDetails: Hashable, Sendable, JSON.Coded {
        @Named("ttl_12h_tokens")
        public var ttl12HTokens: Int64?
        @Named("ttl_30m_tokens")
        public var ttl30MTokens: Int64?

        public init(ttl12HTokens: Int64? = nil, ttl30MTokens: Int64? = nil) {
            self.ttl12HTokens = ttl12HTokens
            self.ttl30MTokens = ttl30MTokens
        }
    }
}

extension OpenRouter.ImageGenerationUsage.Speed {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fast": .fast
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fast: "fast"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ImageGenerationUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionTokensDetails: Hashable, Sendable, JSON.Coded {
        public var audioTokens: Int64?
        public var imageTokens: Int64?
        public var reasoningTokens: Int64?

        public init(audioTokens: Int64? = nil, imageTokens: Int64? = nil, reasoningTokens: Int64? = nil) {
            self.audioTokens = audioTokens
            self.imageTokens = imageTokens
            self.reasoningTokens = reasoningTokens
        }
    }
}

extension OpenRouter.ImageGenerationUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptTokensDetails: Hashable, Sendable, JSON.Coded {
        public var audioTokens: Int64?
        public var cacheWriteTokens: Int64?
        public var cacheWriteTokensDetails: OpenRouter.ImageGenerationUsage.PromptTokensDetails.CacheWriteTokensDetails?
        public var cachedTokens: Int64?
        public var fileTokens: Int64?
        public var videoTokens: Int64?

        public init(
            audioTokens: Int64? = nil,
            cacheWriteTokens: Int64? = nil,
            cacheWriteTokensDetails: OpenRouter.ImageGenerationUsage.PromptTokensDetails.CacheWriteTokensDetails? = nil,
            cachedTokens: Int64? = nil,
            fileTokens: Int64? = nil,
            videoTokens: Int64? = nil
        ) {
            self.audioTokens = audioTokens
            self.cacheWriteTokens = cacheWriteTokens
            self.cacheWriteTokensDetails = cacheWriteTokensDetails
            self.cachedTokens = cachedTokens
            self.fileTokens = fileTokens
            self.videoTokens = videoTokens
        }
    }
}

extension OpenRouter.ImageGenerationUsage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerToolUse: Hashable, Sendable, JSON.Coded {
        public var toolCallsExecuted: Int64?
        public var toolCallsRequested: Int64?
        public var webFetchRequests: Int64?
        public var webSearchRequests: Int64?

        public init(toolCallsExecuted: Int64? = nil, toolCallsRequested: Int64? = nil, webFetchRequests: Int64? = nil, webSearchRequests: Int64? = nil) {
            self.toolCallsExecuted = toolCallsExecuted
            self.toolCallsRequested = toolCallsRequested
            self.webFetchRequests = webFetchRequests
            self.webSearchRequests = webSearchRequests
        }
    }
}

extension OpenRouter.ImageGenerationUsage {
    public enum Speed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fast
        case standard
        case other(String)
    }
}
