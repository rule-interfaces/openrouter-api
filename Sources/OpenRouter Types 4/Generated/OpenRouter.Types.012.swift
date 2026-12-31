public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerationContentResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.GenerationContentData

        public init(data: OpenRouter.GenerationContentData) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBudgetGuardrailPoliciesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.BudgetGuardrailPolicySummary]
        public var totalCount: Int64

        public init(data: [OpenRouter.BudgetGuardrailPolicySummary], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
