public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListModerationGuardrailPoliciesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ModerationGuardrailPolicySummary]
        public var totalCount: Int64

        public init(data: [OpenRouter.ModerationGuardrailPolicySummary], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationGuardrailPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ModerationGuardrailPolicy

        public init(data: OpenRouter.ModerationGuardrailPolicy) {
            self.data = data
        }
    }
}
