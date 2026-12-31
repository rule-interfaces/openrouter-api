public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelAvailabilityAccountGuardrailPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var config: OpenRouter.GuardrailModelAvailabilityPolicyAuthoringConfig
        public var name: String
        public let policyType: OpenRouter.ModelAvailabilityAccountGuardrailPolicyRequest.PolicyType
        public var floorReassignment: OpenRouter.ModelAvailabilityAccountGuardrailPolicyRequest.FloorReassignment?
        public var isDefault: Bool?
        public var keepPreviousDefaultWorkspaces: Bool?
        public var optedOutWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var releasedFloorWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            config: OpenRouter.GuardrailModelAvailabilityPolicyAuthoringConfig,
            name: String,
            floorReassignment: OpenRouter.ModelAvailabilityAccountGuardrailPolicyRequest.FloorReassignment? = nil,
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
            self.policyType = .modelAvailability
        }

        private init(
            config: OpenRouter.GuardrailModelAvailabilityPolicyAuthoringConfig,
            name: String,
            policyType: OpenRouter.ModelAvailabilityAccountGuardrailPolicyRequest.PolicyType,
            floorReassignment: OpenRouter.ModelAvailabilityAccountGuardrailPolicyRequest.FloorReassignment?,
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

extension OpenRouter.ModelAvailabilityAccountGuardrailPolicyRequest.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouter.ModelAvailabilityAccountGuardrailPolicyRequest {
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

extension OpenRouter.ModelAvailabilityAccountGuardrailPolicyRequest {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelAvailability = "model_availability"
    }
}
