public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityGuardrailPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.CapacityGuardrailPolicy

        public init(data: OpenRouter.CapacityGuardrailPolicy) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityGuardrailPolicyDetailResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.CapacityGuardrailPolicyDetail

        public init(data: OpenRouter.CapacityGuardrailPolicyDetail) {
            self.data = data
        }
    }
}
