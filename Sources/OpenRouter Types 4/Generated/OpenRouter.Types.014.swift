public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GuardrailCapacityPolicyAuthoringConfig: Hashable, Sendable, JSON.Coded {
        public var bucketBy: [OpenRouter.GuardrailCapacityPolicyAuthoringConfig.BucketBy]
        public var limits: [OpenRouter.GuardrailCapacityAuthoringLimit]

        public init(bucketBy: [OpenRouter.GuardrailCapacityPolicyAuthoringConfig.BucketBy], limits: [OpenRouter.GuardrailCapacityAuthoringLimit]) {
            self.bucketBy = bucketBy
            self.limits = limits
        }
    }
}

extension OpenRouter.GuardrailCapacityPolicyAuthoringConfig.BucketBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace": .workspace
            case "member": .member
            case "api_key": .apiKey
            case "model": .model
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspace: "workspace"
        case .member: "member"
        case .apiKey: "api_key"
        case .model: "model"
        case .other(let value): value
        }
    }
}

extension OpenRouter.GuardrailCapacityPolicyAuthoringConfig {
    public enum BucketBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspace
        case member
        case apiKey
        case model
        case other(String)
    }
}
