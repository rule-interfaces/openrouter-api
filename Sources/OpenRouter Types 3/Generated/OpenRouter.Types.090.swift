public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelAvailabilityGuardrailPolicySummary: Hashable, Sendable, JSON.Coded {
        public var apiKeyCount: Int64
        public var config: OpenRouter.GuardrailModelAvailabilityPolicyConfig
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memberCount: Int64
        public var name: String
        public let policyType: OpenRouter.ModelAvailabilityGuardrailPolicySummary.PolicyType
        public var isLegacyMapped: Bool?
        public var isWorkspaceDefault: Bool?
        public var legacyGuardrailIds: [String]?
        public var replacedLegacyGuardrailIds: [String]?
        public var updatedAt: String?

        public init(
            apiKeyCount: Int64,
            config: OpenRouter.GuardrailModelAvailabilityPolicyConfig,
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
            self.policyType = .modelAvailability
        }

        private init(
            apiKeyCount: Int64,
            config: OpenRouter.GuardrailModelAvailabilityPolicyConfig,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memberCount: Int64,
            name: String,
            policyType: OpenRouter.ModelAvailabilityGuardrailPolicySummary.PolicyType,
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

extension OpenRouter.ModelAvailabilityGuardrailPolicySummary.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouter.ModelAvailabilityGuardrailPolicySummary {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelAvailability = "model_availability"
    }
}
