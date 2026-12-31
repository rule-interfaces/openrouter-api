public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetGuardrailPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.BudgetGuardrailPolicy

        public init(data: OpenRouter.BudgetGuardrailPolicy) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetGuardrailPolicyDetailResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.BudgetGuardrailPolicyDetail

        public init(data: OpenRouter.BudgetGuardrailPolicyDetail) {
            self.data = data
        }
    }
}
