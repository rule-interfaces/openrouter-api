public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelAvailabilityGuardrailPolicy: Hashable, Sendable, JSON.Coded {
        public var config: OpenRouter.GuardrailModelAvailabilityPolicyConfig
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public let policyType: OpenRouter.ModelAvailabilityGuardrailPolicy.PolicyType

        public init(config: OpenRouter.GuardrailModelAvailabilityPolicyConfig, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String) {
            self.config = config
            self.id = id
            self.name = name
            self.policyType = .modelAvailability
        }

        private init(
            config: OpenRouter.GuardrailModelAvailabilityPolicyConfig,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            policyType: OpenRouter.ModelAvailabilityGuardrailPolicy.PolicyType
        ) {
            self.config = config
            self.id = id
            self.name = name
            self.policyType = policyType
        }
    }
}

extension OpenRouter.ModelAvailabilityGuardrailPolicy.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouter.ModelAvailabilityGuardrailPolicy {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case modelAvailability = "model_availability"
    }
}
