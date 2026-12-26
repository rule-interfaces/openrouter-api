public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimGroupPolicyAssignmentResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ScimGroupPolicyAssignment

        public init(data: OpenRouter.ScimGroupPolicyAssignment) {
            self.data = data
        }
    }
}
