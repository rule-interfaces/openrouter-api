public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerationResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.GenerationResponse.Data

        @inline(never)
        public init(data: OpenRouter.GenerationResponse.Data) {
            self.data = data
        }
    }
}

extension OpenRouter.GenerationResponse.Data.ApiType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completions": .completions
            case "embeddings": .embeddings
            case "rerank": .rerank
            case "decisions": .decisions
            case "extractions": .extractions
            case "video": .video
            case "3d": ._3D
            case "tts": .tts
            case "stt": .stt
            case "image": .image
            case "tools_invoke": .toolsInvoke
            case "realtime": .realtime
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completions: "completions"
        case .embeddings: "embeddings"
        case .rerank: "rerank"
        case .decisions: "decisions"
        case .extractions: "extractions"
        case .video: "video"
        case ._3D: "3d"
        case .tts: "tts"
        case .stt: "stt"
        case .image: "image"
        case .toolsInvoke: "tools_invoke"
        case .realtime: "realtime"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GenerationResponse.Data.DataRegion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "europe": .europe
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .europe: "europe"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GenerationResponse.Data {
    public enum ApiType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completions
        case embeddings
        case rerank
        case decisions
        case extractions
        case video
        case _3D
        case tts
        case stt
        case image
        case toolsInvoke
        case realtime
        case other(String)
    }
}

extension OpenRouter.GenerationResponse.Data {
    public enum DataRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}

extension OpenRouter.GenerationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var dataRegion: OpenRouter.GenerationResponse.Data.DataRegion
        public var id: String
        public var isByok: Bool
        public var model: String
        public var origin: String
        public var totalCost: Double
        public var usage: Double
        public var apiType: OpenRouter.GenerationResponse.Data.ApiType?
        public var appId: Int64?
        public var billedDurationMs: Int64?
        public var cacheDiscount: Double?
        public var cancelled: Bool?
        public var externalUser: String?
        public var finishReason: String?
        public var generationTime: Double?
        public var httpReferer: String?
        public var latency: Double?
        public var metadata: [String: String]?
        public var moderationLatency: Double?
        public var nativeFinishReason: String?
        public var nativeTokensCached: Int64?
        public var nativeTokensCompletion: Int64?
        public var nativeTokensCompletionImages: Int64?
        public var nativeTokensPrompt: Int64?
        public var nativeTokensReasoning: Int64?
        public var numFetches: Int64?
        public var numInputAudioPrompt: Int64?
        public var numMediaCompletion: Int64?
        public var numMediaPrompt: Int64?
        public var numSearchResults: Int64?
        public var presetId: String?
        public var providerName: String?
        public var providerResponses: [OpenRouter.ProviderResponse]?
        public var requestId: String?
        public var responseCacheSourceId: String?
        public var router: String?
        public var serviceTier: String?
        public var sessionId: String?
        public var streamed: Bool?
        public var tokensCompletion: Int64?
        public var tokensPrompt: Int64?
        public var upstreamId: String?
        public var upstreamInferenceCompletionsCost: Double?
        public var upstreamInferenceCost: Double?
        public var upstreamInferencePromptCost: Double?
        public var upstreamInferenceRequestCost: Double?
        public var userAgent: String?
        public var webSearchEngine: String?
        public var workspaceId: String?

        @inline(never)
        public init(
            createdAt: String,
            dataRegion: OpenRouter.GenerationResponse.Data.DataRegion,
            id: String,
            isByok: Bool,
            model: String,
            origin: String,
            totalCost: Double,
            usage: Double,
            apiType: OpenRouter.GenerationResponse.Data.ApiType? = nil,
            appId: Int64? = nil,
            billedDurationMs: Int64? = nil,
            cacheDiscount: Double? = nil,
            cancelled: Bool? = nil,
            externalUser: String? = nil,
            finishReason: String? = nil,
            generationTime: Double? = nil,
            httpReferer: String? = nil,
            latency: Double? = nil,
            metadata: [String: String]? = nil,
            moderationLatency: Double? = nil,
            nativeFinishReason: String? = nil,
            nativeTokensCached: Int64? = nil,
            nativeTokensCompletion: Int64? = nil,
            nativeTokensCompletionImages: Int64? = nil,
            nativeTokensPrompt: Int64? = nil,
            nativeTokensReasoning: Int64? = nil,
            numFetches: Int64? = nil,
            numInputAudioPrompt: Int64? = nil,
            numMediaCompletion: Int64? = nil,
            numMediaPrompt: Int64? = nil,
            numSearchResults: Int64? = nil,
            presetId: String? = nil,
            providerName: String? = nil,
            providerResponses: [OpenRouter.ProviderResponse]? = nil,
            requestId: String? = nil,
            responseCacheSourceId: String? = nil,
            router: String? = nil,
            serviceTier: String? = nil,
            sessionId: String? = nil,
            streamed: Bool? = nil,
            tokensCompletion: Int64? = nil,
            tokensPrompt: Int64? = nil,
            upstreamId: String? = nil,
            upstreamInferenceCompletionsCost: Double? = nil,
            upstreamInferenceCost: Double? = nil,
            upstreamInferencePromptCost: Double? = nil,
            upstreamInferenceRequestCost: Double? = nil,
            userAgent: String? = nil,
            webSearchEngine: String? = nil,
            workspaceId: String? = nil
        ) {
            self.createdAt = createdAt
            self.dataRegion = dataRegion
            self.id = id
            self.isByok = isByok
            self.model = model
            self.origin = origin
            self.totalCost = totalCost
            self.usage = usage
            self.apiType = apiType
            self.appId = appId
            self.billedDurationMs = billedDurationMs
            self.cacheDiscount = cacheDiscount
            self.cancelled = cancelled
            self.externalUser = externalUser
            self.finishReason = finishReason
            self.generationTime = generationTime
            self.httpReferer = httpReferer
            self.latency = latency
            self.metadata = metadata
            self.moderationLatency = moderationLatency
            self.nativeFinishReason = nativeFinishReason
            self.nativeTokensCached = nativeTokensCached
            self.nativeTokensCompletion = nativeTokensCompletion
            self.nativeTokensCompletionImages = nativeTokensCompletionImages
            self.nativeTokensPrompt = nativeTokensPrompt
            self.nativeTokensReasoning = nativeTokensReasoning
            self.numFetches = numFetches
            self.numInputAudioPrompt = numInputAudioPrompt
            self.numMediaCompletion = numMediaCompletion
            self.numMediaPrompt = numMediaPrompt
            self.numSearchResults = numSearchResults
            self.presetId = presetId
            self.providerName = providerName
            self.providerResponses = providerResponses
            self.requestId = requestId
            self.responseCacheSourceId = responseCacheSourceId
            self.router = router
            self.serviceTier = serviceTier
            self.sessionId = sessionId
            self.streamed = streamed
            self.tokensCompletion = tokensCompletion
            self.tokensPrompt = tokensPrompt
            self.upstreamId = upstreamId
            self.upstreamInferenceCompletionsCost = upstreamInferenceCompletionsCost
            self.upstreamInferenceCost = upstreamInferenceCost
            self.upstreamInferencePromptCost = upstreamInferencePromptCost
            self.upstreamInferenceRequestCost = upstreamInferenceRequestCost
            self.userAgent = userAgent
            self.webSearchEngine = webSearchEngine
            self.workspaceId = workspaceId
        }
    }
}
