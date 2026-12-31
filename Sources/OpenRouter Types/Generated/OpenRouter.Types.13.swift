public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAccountGuardrailPoliciesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.AccountGuardrailPolicy]
        public var totalCount: Int64

        public init(data: [OpenRouter.AccountGuardrailPolicy], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
