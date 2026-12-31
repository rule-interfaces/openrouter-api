public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicToolUsesKeep: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AnthropicToolUsesKeep.TypeValue
        public var value: Int64

        public init(value: Int64) {
            self.value = value
            self.type = .toolUses
        }

        private init(type: OpenRouter.AnthropicToolUsesKeep.TypeValue, value: Int64) {
            self.type = type
            self.value = value
        }
    }
}

extension OpenRouter.AnthropicToolUsesKeep.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolUsesKeep {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolUses = "tool_uses"
    }
}
