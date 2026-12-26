public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailPolicyAssignmentResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.GuardrailPolicyAssignmentState

        public init(data: OpenRouter.GuardrailPolicyAssignmentState) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScimGroupOptOutsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ScimGroupOptOut]

        public init(data: [OpenRouter.ScimGroupOptOut]) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListScimGroupPolicyAssignmentsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ScimGroupPolicyAssignment]

        public init(data: [OpenRouter.ScimGroupPolicyAssignment]) {
            self.data = data
        }
    }
}
