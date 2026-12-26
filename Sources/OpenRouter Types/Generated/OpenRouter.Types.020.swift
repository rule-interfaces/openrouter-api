public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationGuardrailPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ModerationGuardrailPolicy

        public init(data: OpenRouter.ModerationGuardrailPolicy) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationGuardrailPolicyDetailResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ModerationGuardrailPolicyDetail

        public init(data: OpenRouter.ModerationGuardrailPolicyDetail) {
            self.data = data
        }
    }
}
