public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake)
    public struct ModerationAccountGuardrailPolicy: Hashable, Sendable, JSON.Coded {
        public var config: OpenRouter.GuardrailModerationPolicyConfig
        public var createdAt: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isDefault: Bool
        public var isSynced: Bool
        public var isWorkspaceDefaultSynced: Bool
        public var name: String
        public var optedOutWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public let policyType: OpenRouter.ModerationAccountGuardrailPolicy.PolicyType
        public var workspaceCount: Int64
        public var workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var updatedAt: String?

        public init(
            config: OpenRouter.GuardrailModerationPolicyConfig,
            createdAt: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isDefault: Bool,
            isSynced: Bool,
            isWorkspaceDefaultSynced: Bool,
            name: String,
            optedOutWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            workspaceCount: Int64,
            workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            updatedAt: String? = nil
        ) {
            self.config = config
            self.createdAt = createdAt
            self.id = id
            self.isDefault = isDefault
            self.isSynced = isSynced
            self.isWorkspaceDefaultSynced = isWorkspaceDefaultSynced
            self.name = name
            self.optedOutWorkspaceIds = optedOutWorkspaceIds
            self.workspaceCount = workspaceCount
            self.workspaceIds = workspaceIds
            self.updatedAt = updatedAt
            self.policyType = .moderation
        }

        private init(
            config: OpenRouter.GuardrailModerationPolicyConfig,
            createdAt: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isDefault: Bool,
            isSynced: Bool,
            isWorkspaceDefaultSynced: Bool,
            name: String,
            optedOutWorkspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            policyType: OpenRouter.ModerationAccountGuardrailPolicy.PolicyType,
            workspaceCount: Int64,
            workspaceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            updatedAt: String?
        ) {
            self.config = config
            self.createdAt = createdAt
            self.id = id
            self.isDefault = isDefault
            self.isSynced = isSynced
            self.isWorkspaceDefaultSynced = isWorkspaceDefaultSynced
            self.name = name
            self.optedOutWorkspaceIds = optedOutWorkspaceIds
            self.policyType = policyType
            self.workspaceCount = workspaceCount
            self.workspaceIds = workspaceIds
            self.updatedAt = updatedAt
        }
    }
}

extension OpenRouter.ModerationAccountGuardrailPolicy.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouter.ModerationAccountGuardrailPolicy {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case moderation
    }
}
