public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicBashCodeExecutionToolResult: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.AnthropicBashCodeExecutionContent
        public var toolUseId: String
        public let type: OpenRouter.AnthropicBashCodeExecutionToolResult.TypeValue

        public init(content: OpenRouter.AnthropicBashCodeExecutionContent, toolUseId: String) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = .bashCodeExecutionToolResult
        }

        private init(content: OpenRouter.AnthropicBashCodeExecutionContent, toolUseId: String, type: OpenRouter.AnthropicBashCodeExecutionToolResult.TypeValue) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicBashCodeExecutionToolResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicBashCodeExecutionToolResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bashCodeExecutionToolResult = "bash_code_execution_tool_result"
    }
}
