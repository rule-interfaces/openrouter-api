public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopServerToolsWhenMaxCost: Hashable, Sendable, JSON.Coded {
        public var maxCostInDollars: Double
        public let type: OpenRouter.StopServerToolsWhenMaxCost.TypeValue

        public init(maxCostInDollars: Double) {
            self.maxCostInDollars = maxCostInDollars
            self.type = .maxCost
        }

        private init(maxCostInDollars: Double, type: OpenRouter.StopServerToolsWhenMaxCost.TypeValue) {
            self.maxCostInDollars = maxCostInDollars
            self.type = type
        }
    }
}

extension OpenRouter.StopServerToolsWhenMaxCost.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.StopServerToolsWhenMaxCost {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case maxCost = "max_cost"
    }
}
