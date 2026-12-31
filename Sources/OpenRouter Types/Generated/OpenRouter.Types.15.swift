public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountGuardrailPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.AccountGuardrailPolicy

        public init(data: OpenRouter.AccountGuardrailPolicy) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCapacityGuardrailPoliciesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.CapacityGuardrailPolicySummary]
        public var totalCount: Int64

        public init(data: [OpenRouter.CapacityGuardrailPolicySummary], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
