public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationAccountGuardrailPolicyRequest: Hashable, Sendable, JSON.Coded {
        public var config: OpenRouter.GuardrailModerationPolicyConfig
        public var name: String
        public let policyType: OpenRouter.ModerationAccountGuardrailPolicyRequest.PolicyType
        public var floorReassignment: OpenRouter.ModerationAccountGuardrailPolicyRequest.FloorReassignment?
        public var isDefault: Bool?
        public var keepPreviousDefaultWorkspaces: Bool?
        public var optedOutWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var releasedFloorWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            config: OpenRouter.GuardrailModerationPolicyConfig,
            name: String,
            floorReassignment: OpenRouter.ModerationAccountGuardrailPolicyRequest.FloorReassignment? = nil,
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
            self.policyType = .moderation
        }

        private init(
            config: OpenRouter.GuardrailModerationPolicyConfig,
            name: String,
            policyType: OpenRouter.ModerationAccountGuardrailPolicyRequest.PolicyType,
            floorReassignment: OpenRouter.ModerationAccountGuardrailPolicyRequest.FloorReassignment?,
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

extension OpenRouter.ModerationAccountGuardrailPolicyRequest.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouter.ModerationAccountGuardrailPolicyRequest {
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

extension OpenRouter.ModerationAccountGuardrailPolicyRequest {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case moderation
    }
}
