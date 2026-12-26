public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicToolReference: Hashable, Sendable, JSON.Coded {
        public var toolName: String
        public let type: OpenRouter.AnthropicToolReference.TypeValue

        public init(toolName: String) {
            self.toolName = toolName
            self.type = .toolReference
        }

        private init(toolName: String, type: OpenRouter.AnthropicToolReference.TypeValue) {
            self.toolName = toolName
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicToolReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolReference = "tool_reference"
    }
}
