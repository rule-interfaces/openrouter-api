public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCodeExecutionToolResult: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.AnthropicCodeExecutionContent
        public var toolUseId: String
        public let type: OpenRouter.AnthropicCodeExecutionToolResult.TypeValue

        public init(content: OpenRouter.AnthropicCodeExecutionContent, toolUseId: String) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = .codeExecutionToolResult
        }

        private init(content: OpenRouter.AnthropicCodeExecutionContent, toolUseId: String, type: OpenRouter.AnthropicCodeExecutionToolResult.TypeValue) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicCodeExecutionToolResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicCodeExecutionToolResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeExecutionToolResult = "code_execution_tool_result"
    }
}
