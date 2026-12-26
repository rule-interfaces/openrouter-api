public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListModelAvailabilityGuardrailPoliciesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ModelAvailabilityGuardrailPolicySummary]
        public var totalCount: Int64

        public init(data: [OpenRouter.ModelAvailabilityGuardrailPolicySummary], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelAvailabilityGuardrailPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ModelAvailabilityGuardrailPolicy

        public init(data: OpenRouter.ModelAvailabilityGuardrailPolicy) {
            self.data = data
        }
    }
}
