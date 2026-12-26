public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCodeExecution20260120Caller: Hashable, Sendable, JSON.Coded {
        public var toolId: String
        public let type: OpenRouter.AnthropicCodeExecution20260120Caller.TypeValue

        public init(toolId: String) {
            self.toolId = toolId
            self.type = .codeExecution20260120
        }

        private init(toolId: String, type: OpenRouter.AnthropicCodeExecution20260120Caller.TypeValue) {
            self.toolId = toolId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicCodeExecution20260120Caller.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicCodeExecution20260120Caller {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeExecution20260120 = "code_execution_20260120"
    }
}
