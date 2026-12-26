public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCodeExecution20250825Caller: Hashable, Sendable, JSON.Coded {
        public var toolId: String
        public let type: OpenRouter.AnthropicCodeExecution20250825Caller.TypeValue

        public init(toolId: String) {
            self.toolId = toolId
            self.type = .codeExecution20250825
        }

        private init(toolId: String, type: OpenRouter.AnthropicCodeExecution20250825Caller.TypeValue) {
            self.toolId = toolId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicCodeExecution20250825Caller.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicCodeExecution20250825Caller {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeExecution20250825 = "code_execution_20250825"
    }
}
