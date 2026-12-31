public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    public enum AccountGuardrailPolicyRequest: Hashable, Sendable, JSON.Coded {
        indirect case budgetAccountGuardrailPolicyRequest(OpenRouter.BudgetAccountGuardrailPolicyRequest)
        indirect case moderationAccountGuardrailPolicyRequest(OpenRouter.ModerationAccountGuardrailPolicyRequest)
        indirect case modelAvailabilityAccountGuardrailPolicyRequest(OpenRouter.ModelAvailabilityAccountGuardrailPolicyRequest)
        case other(JSON)
    }
}

extension OpenRouter.AccountGuardrailPolicyRequest {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["policy_type"] == .string("budget") {
                    return .budgetAccountGuardrailPolicyRequest(try OpenRouter.BudgetAccountGuardrailPolicyRequest.coder.parse(json: json))
                }
                if json.isObject && json["policy_type"] == .string("moderation") {
                    return .moderationAccountGuardrailPolicyRequest(try OpenRouter.ModerationAccountGuardrailPolicyRequest.coder.parse(json: json))
                }
                if json.isObject && json["policy_type"] == .string("model_availability") {
                    return .modelAvailabilityAccountGuardrailPolicyRequest(try OpenRouter.ModelAvailabilityAccountGuardrailPolicyRequest.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .budgetAccountGuardrailPolicyRequest(let value): try OpenRouter.BudgetAccountGuardrailPolicyRequest.coder.json(value)
                case .moderationAccountGuardrailPolicyRequest(let value): try OpenRouter.ModerationAccountGuardrailPolicyRequest.coder.json(value)
                case .modelAvailabilityAccountGuardrailPolicyRequest(let value): try OpenRouter.ModelAvailabilityAccountGuardrailPolicyRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
