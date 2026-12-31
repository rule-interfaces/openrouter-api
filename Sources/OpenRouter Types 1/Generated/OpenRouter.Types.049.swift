public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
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
    public struct GuardrailPolicyAssignmentState: Hashable, Sendable, JSON.Coded {
        public var optedOut: Bool
        public var policyIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var workspaceDefaultPolicyIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(optedOut: Bool, policyIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], workspaceDefaultPolicyIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.optedOut = optedOut
            self.policyIds = policyIds
            self.workspaceDefaultPolicyIds = workspaceDefaultPolicyIds
        }
    }
}
