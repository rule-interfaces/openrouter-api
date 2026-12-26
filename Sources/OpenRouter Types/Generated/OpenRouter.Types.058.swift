public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CapacityGuardrailPolicy: Hashable, Sendable, JSON.Coded {
        public var config: OpenRouter.GuardrailCapacityPolicyConfig
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public let policyType: OpenRouter.CapacityGuardrailPolicy.PolicyType

        public init(config: OpenRouter.GuardrailCapacityPolicyConfig, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String) {
            self.config = config
            self.id = id
            self.name = name
            self.policyType = .rateLimit
        }

        private init(config: OpenRouter.GuardrailCapacityPolicyConfig, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, policyType: OpenRouter.CapacityGuardrailPolicy.PolicyType) {
            self.config = config
            self.id = id
            self.name = name
            self.policyType = policyType
        }
    }
}

extension OpenRouter.CapacityGuardrailPolicy.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouter.CapacityGuardrailPolicy {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimit = "rate_limit"
    }
}
