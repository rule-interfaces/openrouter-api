public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicContainerSkill: Hashable, Sendable, JSON.Coded {
        public var skillId: String
        public var type: OpenRouter.AnthropicContainerSkill.TypeValue
        public var version: String

        public init(skillId: String, type: OpenRouter.AnthropicContainerSkill.TypeValue, version: String) {
            self.skillId = skillId
            self.type = type
            self.version = version
        }
    }
}

extension OpenRouter.AnthropicContainerSkill.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "anthropic": .anthropic
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anthropic: "anthropic"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AnthropicContainerSkill {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anthropic
        case custom
        case other(String)
    }
}
