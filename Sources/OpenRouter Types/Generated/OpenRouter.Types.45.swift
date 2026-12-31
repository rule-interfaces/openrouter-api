public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationGuardrailPolicySummary: Hashable, Sendable, JSON.Coded {
        public var apiKeyCount: Int64
        public var config: OpenRouter.GuardrailModerationPolicyConfig
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memberCount: Int64
        public var name: String
        public let policyType: OpenRouter.ModerationGuardrailPolicySummary.PolicyType
        public var isLegacyMapped: Bool?
        public var isWorkspaceDefault: Bool?
        public var legacyGuardrailIds: [String]?
        public var replacedLegacyGuardrailIds: [String]?
        public var updatedAt: String?

        public init(
            apiKeyCount: Int64,
            config: OpenRouter.GuardrailModerationPolicyConfig,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memberCount: Int64,
            name: String,
            isLegacyMapped: Bool? = nil,
            isWorkspaceDefault: Bool? = nil,
            legacyGuardrailIds: [String]? = nil,
            replacedLegacyGuardrailIds: [String]? = nil,
            updatedAt: String? = nil
        ) {
            self.apiKeyCount = apiKeyCount
            self.config = config
            self.id = id
            self.memberCount = memberCount
            self.name = name
            self.isLegacyMapped = isLegacyMapped
            self.isWorkspaceDefault = isWorkspaceDefault
            self.legacyGuardrailIds = legacyGuardrailIds
            self.replacedLegacyGuardrailIds = replacedLegacyGuardrailIds
            self.updatedAt = updatedAt
            self.policyType = .moderation
        }

        private init(
            apiKeyCount: Int64,
            config: OpenRouter.GuardrailModerationPolicyConfig,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memberCount: Int64,
            name: String,
            policyType: OpenRouter.ModerationGuardrailPolicySummary.PolicyType,
            isLegacyMapped: Bool?,
            isWorkspaceDefault: Bool?,
            legacyGuardrailIds: [String]?,
            replacedLegacyGuardrailIds: [String]?,
            updatedAt: String?
        ) {
            self.apiKeyCount = apiKeyCount
            self.config = config
            self.id = id
            self.memberCount = memberCount
            self.name = name
            self.policyType = policyType
            self.isLegacyMapped = isLegacyMapped
            self.isWorkspaceDefault = isWorkspaceDefault
            self.legacyGuardrailIds = legacyGuardrailIds
            self.replacedLegacyGuardrailIds = replacedLegacyGuardrailIds
            self.updatedAt = updatedAt
        }
    }
}

extension OpenRouter.ModerationGuardrailPolicySummary.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouter.ModerationGuardrailPolicySummary {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case moderation
    }
}
