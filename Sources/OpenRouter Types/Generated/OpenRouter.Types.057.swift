public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityGuardrailPolicySummary: Hashable, Sendable, JSON.Coded {
        public var apiKeyCount: Int64
        public var config: OpenRouter.GuardrailCapacityPolicyConfig
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var memberCount: Int64
        public var name: String
        public let policyType: OpenRouter.CapacityGuardrailPolicySummary.PolicyType
        public var isWorkspaceDefault: Bool?
        public var updatedAt: String?

        public init(
            apiKeyCount: Int64,
            config: OpenRouter.GuardrailCapacityPolicyConfig,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memberCount: Int64,
            name: String,
            isWorkspaceDefault: Bool? = nil,
            updatedAt: String? = nil
        ) {
            self.apiKeyCount = apiKeyCount
            self.config = config
            self.id = id
            self.memberCount = memberCount
            self.name = name
            self.isWorkspaceDefault = isWorkspaceDefault
            self.updatedAt = updatedAt
            self.policyType = .rateLimit
        }

        private init(
            apiKeyCount: Int64,
            config: OpenRouter.GuardrailCapacityPolicyConfig,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            memberCount: Int64,
            name: String,
            policyType: OpenRouter.CapacityGuardrailPolicySummary.PolicyType,
            isWorkspaceDefault: Bool?,
            updatedAt: String?
        ) {
            self.apiKeyCount = apiKeyCount
            self.config = config
            self.id = id
            self.memberCount = memberCount
            self.name = name
            self.policyType = policyType
            self.isWorkspaceDefault = isWorkspaceDefault
            self.updatedAt = updatedAt
        }
    }
}

extension OpenRouter.CapacityGuardrailPolicySummary.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouter.CapacityGuardrailPolicySummary {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimit = "rate_limit"
    }
}
