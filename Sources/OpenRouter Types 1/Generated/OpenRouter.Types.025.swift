public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoBetaRouterPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.AutoBetaRouterPlugin.Id
        public var allowedModels: [String]?
        public var costQualityTradeoff: Int64?
        public var costTier: OpenRouter.AutoBetaRouterPlugin.CostTier?
        public var enabled: Bool?
        public var excludedModels: [String]?

        public init(
            allowedModels: [String]? = nil,
            costQualityTradeoff: Int64? = nil,
            costTier: OpenRouter.AutoBetaRouterPlugin.CostTier? = nil,
            enabled: Bool? = nil,
            excludedModels: [String]? = nil
        ) {
            self.allowedModels = allowedModels
            self.costQualityTradeoff = costQualityTradeoff
            self.costTier = costTier
            self.enabled = enabled
            self.excludedModels = excludedModels
            self.id = .autoBetaRouter
        }

        private init(
            id: OpenRouter.AutoBetaRouterPlugin.Id,
            allowedModels: [String]?,
            costQualityTradeoff: Int64?,
            costTier: OpenRouter.AutoBetaRouterPlugin.CostTier?,
            enabled: Bool?,
            excludedModels: [String]?
        ) {
            self.id = id
            self.allowedModels = allowedModels
            self.costQualityTradeoff = costQualityTradeoff
            self.costTier = costTier
            self.enabled = enabled
            self.excludedModels = excludedModels
        }
    }
}

extension OpenRouter.AutoBetaRouterPlugin.CostTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AutoBetaRouterPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.AutoBetaRouterPlugin {
    public enum CostTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}

extension OpenRouter.AutoBetaRouterPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case autoBetaRouter = "auto-beta-router"
    }
}
