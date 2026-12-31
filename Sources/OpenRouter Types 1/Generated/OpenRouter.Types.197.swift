public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailBudgetPolicyConfig: Hashable, Sendable, JSON.Coded {
        public var includeByokInBudgets: Bool?
        public var limitUsd: Double?
        public var resetInterval: OpenRouter.GuardrailBudgetPolicyConfig.ResetInterval?

        public init(includeByokInBudgets: Bool? = nil, limitUsd: Double? = nil, resetInterval: OpenRouter.GuardrailBudgetPolicyConfig.ResetInterval? = nil) {
            self.includeByokInBudgets = includeByokInBudgets
            self.limitUsd = limitUsd
            self.resetInterval = resetInterval
        }
    }
}

extension OpenRouter.GuardrailBudgetPolicyConfig.ResetInterval {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailBudgetPolicyConfig {
    public enum ResetInterval: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}
