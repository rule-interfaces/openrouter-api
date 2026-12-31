public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelAvailabilityGuardrailPolicyDetailResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ModelAvailabilityGuardrailPolicyDetail

        public init(data: OpenRouter.ModelAvailabilityGuardrailPolicyDetail) {
            self.data = data
        }
    }
}
