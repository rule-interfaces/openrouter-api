public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationGuardrailPolicy: Hashable, Sendable, JSON.Coded {
        public var config: OpenRouter.GuardrailModerationPolicyConfig
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public let policyType: OpenRouter.ModerationGuardrailPolicy.PolicyType

        public init(config: OpenRouter.GuardrailModerationPolicyConfig, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String) {
            self.config = config
            self.id = id
            self.name = name
            self.policyType = .moderation
        }

        private init(config: OpenRouter.GuardrailModerationPolicyConfig, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, policyType: OpenRouter.ModerationGuardrailPolicy.PolicyType) {
            self.config = config
            self.id = id
            self.name = name
            self.policyType = policyType
        }
    }
}

extension OpenRouter.ModerationGuardrailPolicy.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouter.ModerationGuardrailPolicy {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case moderation
    }
}
