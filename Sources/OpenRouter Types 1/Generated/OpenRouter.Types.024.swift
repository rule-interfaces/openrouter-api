public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoRouterPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.AutoRouterPlugin.Id
        public var allowedModels: [String]?
        public var costQualityTradeoff: Int64?
        public var costTier: OpenRouter.AutoRouterPlugin.CostTier?
        public var enabled: Bool?
        public var excludedModels: [String]?
        public var pinModel: Bool?

        public init(
            allowedModels: [String]? = nil,
            costQualityTradeoff: Int64? = nil,
            costTier: OpenRouter.AutoRouterPlugin.CostTier? = nil,
            enabled: Bool? = nil,
            excludedModels: [String]? = nil,
            pinModel: Bool? = nil
        ) {
            self.allowedModels = allowedModels
            self.costQualityTradeoff = costQualityTradeoff
            self.costTier = costTier
            self.enabled = enabled
            self.excludedModels = excludedModels
            self.pinModel = pinModel
            self.id = .autoRouter
        }

        private init(
            id: OpenRouter.AutoRouterPlugin.Id,
            allowedModels: [String]?,
            costQualityTradeoff: Int64?,
            costTier: OpenRouter.AutoRouterPlugin.CostTier?,
            enabled: Bool?,
            excludedModels: [String]?,
            pinModel: Bool?
        ) {
            self.id = id
            self.allowedModels = allowedModels
            self.costQualityTradeoff = costQualityTradeoff
            self.costTier = costTier
            self.enabled = enabled
            self.excludedModels = excludedModels
            self.pinModel = pinModel
        }
    }
}

extension OpenRouter.AutoRouterPlugin.CostTier {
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

extension OpenRouter.AutoRouterPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.AutoRouterPlugin {
    public enum CostTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}

extension OpenRouter.AutoRouterPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case autoRouter = "auto-router"
    }
}
