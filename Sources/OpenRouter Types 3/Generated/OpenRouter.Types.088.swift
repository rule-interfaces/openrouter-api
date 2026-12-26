public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelAvailabilityGuardrailPolicyDetail: Hashable, Sendable, JSON.Coded {
        public var apiKeyHashes: [String]
        public var config: OpenRouter.GuardrailModelAvailabilityPolicyConfig
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memberIds: [String]
        public var name: String
        public var optedOutApiKeyHashes: [String]
        public var overriddenApiKeyHashes: [String]
        public let policyType: OpenRouter.ModelAvailabilityGuardrailPolicyDetail.PolicyType
        public var isWorkspaceDefault: Bool?
        public var optedOutMemberIds: [String]?
        public var overriddenMemberIds: [String]?
        public var reference: OpenRouter.ModelAvailabilityGuardrailPolicyDetail.Reference?
        public var replacesLegacyDefault: Bool?
        public var updatedAt: String?

        public init(
            apiKeyHashes: [String],
            config: OpenRouter.GuardrailModelAvailabilityPolicyConfig,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memberIds: [String],
            name: String,
            optedOutApiKeyHashes: [String],
            overriddenApiKeyHashes: [String],
            isWorkspaceDefault: Bool? = nil,
            optedOutMemberIds: [String]? = nil,
            overriddenMemberIds: [String]? = nil,
            reference: OpenRouter.ModelAvailabilityGuardrailPolicyDetail.Reference? = nil,
            replacesLegacyDefault: Bool? = nil,
            updatedAt: String? = nil
        ) {
            self.apiKeyHashes = apiKeyHashes
            self.config = config
            self.id = id
            self.memberIds = memberIds
            self.name = name
            self.optedOutApiKeyHashes = optedOutApiKeyHashes
            self.overriddenApiKeyHashes = overriddenApiKeyHashes
            self.isWorkspaceDefault = isWorkspaceDefault
            self.optedOutMemberIds = optedOutMemberIds
            self.overriddenMemberIds = overriddenMemberIds
            self.reference = reference
            self.replacesLegacyDefault = replacesLegacyDefault
            self.updatedAt = updatedAt
            self.policyType = .modelAvailability
        }

        private init(
            apiKeyHashes: [String],
            config: OpenRouter.GuardrailModelAvailabilityPolicyConfig,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memberIds: [String],
            name: String,
            optedOutApiKeyHashes: [String],
            overriddenApiKeyHashes: [String],
            policyType: OpenRouter.ModelAvailabilityGuardrailPolicyDetail.PolicyType,
            isWorkspaceDefault: Bool?,
            optedOutMemberIds: [String]?,
            overriddenMemberIds: [String]?,
            reference: OpenRouter.ModelAvailabilityGuardrailPolicyDetail.Reference?,
            replacesLegacyDefault: Bool?,
            updatedAt: String?
        ) {
            self.apiKeyHashes = apiKeyHashes
            self.config = config
            self.id = id
            self.memberIds = memberIds
            self.name = name
            self.optedOutApiKeyHashes = optedOutApiKeyHashes
            self.overriddenApiKeyHashes = overriddenApiKeyHashes
            self.policyType = policyType
            self.isWorkspaceDefault = isWorkspaceDefault
            self.optedOutMemberIds = optedOutMemberIds
            self.overriddenMemberIds = overriddenMemberIds
            self.reference = reference
            self.replacesLegacyDefault = replacesLegacyDefault
            self.updatedAt = updatedAt
        }
    }
}

extension OpenRouter.ModelAvailabilityGuardrailPolicyDetail.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouter.ModelAvailabilityGuardrailPolicyDetail.Reference {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "legacy_mapping": .legacyMapping
            case "account_default": .accountDefault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .legacyMapping: "legacy_mapping"
        case .accountDefault: "account_default"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ModelAvailabilityGuardrailPolicyDetail {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelAvailability = "model_availability"
    }
}

extension OpenRouter.ModelAvailabilityGuardrailPolicyDetail {
    public enum Reference: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legacyMapping
        case accountDefault
        case other(String)
    }
}
