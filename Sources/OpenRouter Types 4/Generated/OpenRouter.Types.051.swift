public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenRouterMetadata: Hashable, Sendable, JSON.Coded {
        public var attempt: Int64
        public var endpoints: OpenRouter.EndpointsMetadata
        public var isByok: Bool
        public var requested: String
        public var strategy: OpenRouter.OpenRouterMetadata.Strategy
        public var summary: String
        public var attempts: [OpenRouter.RouterAttempt]?
        public var generationTime: Int64?
        public var params: OpenRouter.RouterParams?
        public var pipeline: [OpenRouter.PipelineStage]?
        public var region: String?

        public init(
            attempt: Int64,
            endpoints: OpenRouter.EndpointsMetadata,
            isByok: Bool,
            requested: String,
            strategy: OpenRouter.OpenRouterMetadata.Strategy,
            summary: String,
            attempts: [OpenRouter.RouterAttempt]? = nil,
            generationTime: Int64? = nil,
            params: OpenRouter.RouterParams? = nil,
            pipeline: [OpenRouter.PipelineStage]? = nil,
            region: String? = nil
        ) {
            self.attempt = attempt
            self.endpoints = endpoints
            self.isByok = isByok
            self.requested = requested
            self.strategy = strategy
            self.summary = summary
            self.attempts = attempts
            self.generationTime = generationTime
            self.params = params
            self.pipeline = pipeline
            self.region = region
        }
    }
}

extension OpenRouter.OpenRouterMetadata.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "auto": .auto
            case "free": .free
            case "latest": .latest
            case "alias": .alias
            case "fallback": .fallback
            case "pareto": .pareto
            case "bodybuilder": .bodybuilder
            case "fusion": .fusion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .auto: "auto"
        case .free: "free"
        case .latest: "latest"
        case .alias: "alias"
        case .fallback: "fallback"
        case .pareto: "pareto"
        case .bodybuilder: "bodybuilder"
        case .fusion: "fusion"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OpenRouterMetadata {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case auto
        case free
        case latest
        case alias
        case fallback
        case pareto
        case bodybuilder
        case fusion
        case other(String)
    }
}
