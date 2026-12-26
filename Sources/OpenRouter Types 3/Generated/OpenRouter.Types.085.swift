public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailCapacityAuthoringLimit: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var models: OpenRouter.GuardrailCapacityLimitModels
        public var unit: OpenRouter.GuardrailCapacityAuthoringLimit.Unit

        public init(limit: Int64, models: OpenRouter.GuardrailCapacityLimitModels, unit: OpenRouter.GuardrailCapacityAuthoringLimit.Unit) {
            self.limit = limit
            self.models = models
            self.unit = unit
        }
    }
}

extension OpenRouter.GuardrailCapacityAuthoringLimit.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tokens": .tokens
            case "requests": .requests
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tokens: "tokens"
        case .requests: "requests"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailCapacityAuthoringLimit {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tokens
        case requests
        case other(String)
    }
}
