import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchListItem: Hashable, Sendable, JSON.Coded {
        public let completionWindow: OpenRouter.BatchListItem.CompletionWindow
        public var createdAt: Int64
        public var endpoint: String
        public var id: String
        public var model: String
        public let object: OpenRouter.BatchListItem.Object
        public var requestCounts: OpenRouter.BatchListItem.RequestCounts
        public var results: JSON
        public var status: OpenRouter.BatchListItem.Status
        public var error: OpenRouter.BatchListItem.Error?
        public var expiresAt: Int64?
        public var finalizedAt: Int64?
        public var output: OpenRouter.BatchOutputReference?
        public var provider: String?
        public var usage: OpenRouter.BatchListItem.Usage?

        public init(
            createdAt: Int64,
            endpoint: String,
            id: String,
            model: String,
            requestCounts: OpenRouter.BatchListItem.RequestCounts,
            results: JSON,
            status: OpenRouter.BatchListItem.Status,
            error: OpenRouter.BatchListItem.Error? = nil,
            expiresAt: Int64? = nil,
            finalizedAt: Int64? = nil,
            output: OpenRouter.BatchOutputReference? = nil,
            provider: String? = nil,
            usage: OpenRouter.BatchListItem.Usage? = nil
        ) {
            self.createdAt = createdAt
            self.endpoint = endpoint
            self.id = id
            self.model = model
            self.requestCounts = requestCounts
            self.results = results
            self.status = status
            self.error = error
            self.expiresAt = expiresAt
            self.finalizedAt = finalizedAt
            self.output = output
            self.provider = provider
            self.usage = usage
            self.completionWindow = ._24H
            self.object = .batch
        }

        private init(
            completionWindow: OpenRouter.BatchListItem.CompletionWindow,
            createdAt: Int64,
            endpoint: String,
            id: String,
            model: String,
            object: OpenRouter.BatchListItem.Object,
            requestCounts: OpenRouter.BatchListItem.RequestCounts,
            results: JSON,
            status: OpenRouter.BatchListItem.Status,
            error: OpenRouter.BatchListItem.Error?,
            expiresAt: Int64?,
            finalizedAt: Int64?,
            output: OpenRouter.BatchOutputReference?,
            provider: String?,
            usage: OpenRouter.BatchListItem.Usage?
        ) {
            self.completionWindow = completionWindow
            self.createdAt = createdAt
            self.endpoint = endpoint
            self.id = id
            self.model = model
            self.object = object
            self.requestCounts = requestCounts
            self.results = results
            self.status = status
            self.error = error
            self.expiresAt = expiresAt
            self.finalizedAt = finalizedAt
            self.output = output
            self.provider = provider
            self.usage = usage
        }
    }
}

extension OpenRouter.BatchListItem.CompletionWindow {
    public var description: String { rawValue }
}

extension OpenRouter.BatchListItem.Object {
    public var description: String { rawValue }
}

extension OpenRouter.BatchListItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "validating": .validating
            case "in_progress": .inProgress
            case "finalizing": .finalizing
            case "completed": .completed
            case "failed": .failed
            case "expired": .expired
            case "cancelling": .cancelling
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .validating: "validating"
        case .inProgress: "in_progress"
        case .finalizing: "finalizing"
        case .completed: "completed"
        case .failed: "failed"
        case .expired: "expired"
        case .cancelling: "cancelling"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension OpenRouter.BatchListItem.Usage.PromptTokensDetails {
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

extension OpenRouter.BatchListItem.Usage.Speed {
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

extension OpenRouter.BatchListItem.Usage {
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

extension OpenRouter.BatchListItem.Usage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptTokensDetails: Hashable, Sendable, JSON.Coded {
        public var audioTokens: Int64?
        public var cacheWriteTokens: Int64?
        public var cacheWriteTokensDetails: OpenRouter.BatchListItem.Usage.PromptTokensDetails.CacheWriteTokensDetails?
        public var cachedTokens: Int64?
        public var fileTokens: Int64?
        public var videoTokens: Int64?

        public init(
            audioTokens: Int64? = nil,
            cacheWriteTokens: Int64? = nil,
            cacheWriteTokensDetails: OpenRouter.BatchListItem.Usage.PromptTokensDetails.CacheWriteTokensDetails? = nil,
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

extension OpenRouter.BatchListItem.Usage {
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

extension OpenRouter.BatchListItem.Usage {
    public enum Speed: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fast
        case standard
        case other(String)
    }
}

extension OpenRouter.BatchListItem {
    public enum CompletionWindow: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _24H = "24h"
    }
}

extension OpenRouter.BatchListItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension OpenRouter.BatchListItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batch
    }
}

extension OpenRouter.BatchListItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestCounts: Hashable, Sendable, JSON.Coded {
        public var completed: Int64
        public var failed: Int64
        public var total: Int64

        public init(completed: Int64, failed: Int64, total: Int64) {
            self.completed = completed
            self.failed = failed
            self.total = total
        }
    }
}

extension OpenRouter.BatchListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case validating
        case inProgress
        case finalizing
        case completed
        case failed
        case expired
        case cancelling
        case cancelled
        case other(String)
    }
}

extension OpenRouter.BatchListItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var completionTokens: Int64
        public var promptTokens: Int64
        public var totalTokens: Int64
        public var cacheCreation: OpenRouter.AnthropicCacheCreation?
        public var completionTokensDetails: OpenRouter.BatchListItem.Usage.CompletionTokensDetails?
        public var cost: Double?
        public var costDetails: OpenRouter.CostDetails?
        public var isByok: Bool?
        public var iterations: [OpenRouter.AnthropicUsageIteration]?
        public var promptTokensDetails: OpenRouter.BatchListItem.Usage.PromptTokensDetails?
        public var serverToolUse: OpenRouter.BatchListItem.Usage.ServerToolUse?
        public var serviceTier: String?
        public var speed: OpenRouter.BatchListItem.Usage.Speed?

        public init(
            completionTokens: Int64,
            promptTokens: Int64,
            totalTokens: Int64,
            cacheCreation: OpenRouter.AnthropicCacheCreation? = nil,
            completionTokensDetails: OpenRouter.BatchListItem.Usage.CompletionTokensDetails? = nil,
            cost: Double? = nil,
            costDetails: OpenRouter.CostDetails? = nil,
            isByok: Bool? = nil,
            iterations: [OpenRouter.AnthropicUsageIteration]? = nil,
            promptTokensDetails: OpenRouter.BatchListItem.Usage.PromptTokensDetails? = nil,
            serverToolUse: OpenRouter.BatchListItem.Usage.ServerToolUse? = nil,
            serviceTier: String? = nil,
            speed: OpenRouter.BatchListItem.Usage.Speed? = nil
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
