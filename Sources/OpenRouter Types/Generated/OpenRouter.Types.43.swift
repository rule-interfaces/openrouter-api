public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    public enum AccountGuardrailPolicy: Hashable, Sendable, JSON.Coded {
        indirect case budgetAccountGuardrailPolicy(OpenRouter.BudgetAccountGuardrailPolicy)
        indirect case moderationAccountGuardrailPolicy(OpenRouter.ModerationAccountGuardrailPolicy)
        indirect case modelAvailabilityAccountGuardrailPolicy(OpenRouter.ModelAvailabilityAccountGuardrailPolicy)
        case other(JSON)
    }
}

extension OpenRouter.AccountGuardrailPolicy {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["policy_type"] == .string("budget") { return .budgetAccountGuardrailPolicy(try OpenRouter.BudgetAccountGuardrailPolicy.coder.parse(json: json)) }
                if json.isObject && json["policy_type"] == .string("moderation") { return .moderationAccountGuardrailPolicy(try OpenRouter.ModerationAccountGuardrailPolicy.coder.parse(json: json)) }
                if json.isObject && json["policy_type"] == .string("model_availability") {
                    return .modelAvailabilityAccountGuardrailPolicy(try OpenRouter.ModelAvailabilityAccountGuardrailPolicy.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .budgetAccountGuardrailPolicy(let value): try OpenRouter.BudgetAccountGuardrailPolicy.coder.json(value)
                case .moderationAccountGuardrailPolicy(let value): try OpenRouter.ModerationAccountGuardrailPolicy.coder.json(value)
                case .modelAvailabilityAccountGuardrailPolicy(let value): try OpenRouter.ModelAvailabilityAccountGuardrailPolicy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
