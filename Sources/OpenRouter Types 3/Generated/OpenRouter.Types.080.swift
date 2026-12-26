public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetAccountGuardrailPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var config: OpenRouter.GuardrailBudgetPolicyAuthoringConfig
        public var name: String
        public let policyType: OpenRouter.BudgetAccountGuardrailPolicyRequest.PolicyType
        public var floorReassignment: OpenRouter.BudgetAccountGuardrailPolicyRequest.FloorReassignment?
        public var isDefault: Bool?
        public var keepPreviousDefaultWorkspaces: Bool?
        public var optedOutWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var releasedFloorWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            config: OpenRouter.GuardrailBudgetPolicyAuthoringConfig,
            name: String,
            floorReassignment: OpenRouter.BudgetAccountGuardrailPolicyRequest.FloorReassignment? = nil,
            isDefault: Bool? = nil,
            keepPreviousDefaultWorkspaces: Bool? = nil,
            optedOutWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            releasedFloorWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.config = config
            self.name = name
            self.floorReassignment = floorReassignment
            self.isDefault = isDefault
            self.keepPreviousDefaultWorkspaces = keepPreviousDefaultWorkspaces
            self.optedOutWorkspaceIds = optedOutWorkspaceIds
            self.releasedFloorWorkspaceIds = releasedFloorWorkspaceIds
            self.workspaceIds = workspaceIds
            self.policyType = .budget
        }

        private init(
            config: OpenRouter.GuardrailBudgetPolicyAuthoringConfig,
            name: String,
            policyType: OpenRouter.BudgetAccountGuardrailPolicyRequest.PolicyType,
            floorReassignment: OpenRouter.BudgetAccountGuardrailPolicyRequest.FloorReassignment?,
            isDefault: Bool?,
            keepPreviousDefaultWorkspaces: Bool?,
            optedOutWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?,
            releasedFloorWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?,
            workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        ) {
            self.config = config
            self.name = name
            self.policyType = policyType
            self.floorReassignment = floorReassignment
            self.isDefault = isDefault
            self.keepPreviousDefaultWorkspaces = keepPreviousDefaultWorkspaces
            self.optedOutWorkspaceIds = optedOutWorkspaceIds
            self.releasedFloorWorkspaceIds = releasedFloorWorkspaceIds
            self.workspaceIds = workspaceIds
        }
    }
}

extension OpenRouter.BudgetAccountGuardrailPolicyRequest.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouter.BudgetAccountGuardrailPolicyRequest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FloorReassignment: Hashable, Sendable, JSON.Coded {
        public var policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.policyId = policyId
            self.workspaceIds = workspaceIds
        }
    }
}

extension OpenRouter.BudgetAccountGuardrailPolicyRequest {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case budget
    }
}
