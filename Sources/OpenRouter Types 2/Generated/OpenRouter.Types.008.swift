public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ParetoRouterPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.ParetoRouterPlugin.Id
        public var enabled: Bool?
        public var maxPrice: Double?
        public var minCodingScore: Double?
        public var priceSource: OpenRouter.ParetoRouterPlugin.PriceSource?

        public init(enabled: Bool? = nil, maxPrice: Double? = nil, minCodingScore: Double? = nil, priceSource: OpenRouter.ParetoRouterPlugin.PriceSource? = nil) {
            self.enabled = enabled
            self.maxPrice = maxPrice
            self.minCodingScore = minCodingScore
            self.priceSource = priceSource
            self.id = .paretoRouter
        }

        private init(id: OpenRouter.ParetoRouterPlugin.Id, enabled: Bool?, maxPrice: Double?, minCodingScore: Double?, priceSource: OpenRouter.ParetoRouterPlugin.PriceSource?) {
            self.id = id
            self.enabled = enabled
            self.maxPrice = maxPrice
            self.minCodingScore = minCodingScore
            self.priceSource = priceSource
        }
    }
}

extension OpenRouter.ParetoRouterPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.ParetoRouterPlugin.PriceSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prompt": .prompt
            case "weighted_avg": .weightedAvg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prompt: "prompt"
        case .weightedAvg: "weighted_avg"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ParetoRouterPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case paretoRouter = "pareto-router"
    }
}

extension OpenRouter.ParetoRouterPlugin {
    public enum PriceSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prompt
        case weightedAvg
        case other(String)
    }
}
