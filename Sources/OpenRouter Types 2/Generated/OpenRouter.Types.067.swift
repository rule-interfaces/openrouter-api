public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimGroupOptOut: Hashable, Sendable, JSON.Coded {
        public var policyType: OpenRouter.ScimGroupOptOut.PolicyType
        public var userId: String

        public init(policyType: OpenRouter.ScimGroupOptOut.PolicyType, userId: String) {
            self.policyType = policyType
            self.userId = userId
        }
    }
}

extension OpenRouter.ScimGroupOptOut.PolicyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "budget": .budget
            case "model_availability": .modelAvailability
            case "moderation": .moderation
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .budget: "budget"
        case .modelAvailability: "model_availability"
        case .moderation: "moderation"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ScimGroupOptOut {
    public enum PolicyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case budget
        case modelAvailability
        case moderation
        case rateLimit
        case other(String)
    }
}
