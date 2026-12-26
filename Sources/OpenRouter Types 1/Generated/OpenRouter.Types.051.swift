public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteGuardrailPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Bool

        public init(data: Bool) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeGuardrailPolicyAssignmentResponse: Hashable, Sendable, JSON.Coded {
        public var data: Bool

        public init(data: Bool) {
            self.data = data
        }
    }
}
