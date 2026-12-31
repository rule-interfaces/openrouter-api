public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicTextEditorCodeExecutionToolResult: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.AnthropicTextEditorCodeExecutionContent
        public var toolUseId: String
        public let type: OpenRouter.AnthropicTextEditorCodeExecutionToolResult.TypeValue

        public init(content: OpenRouter.AnthropicTextEditorCodeExecutionContent, toolUseId: String) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = .textEditorCodeExecutionToolResult
        }

        private init(content: OpenRouter.AnthropicTextEditorCodeExecutionContent, toolUseId: String, type: OpenRouter.AnthropicTextEditorCodeExecutionToolResult.TypeValue) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionToolResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionToolResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textEditorCodeExecutionToolResult = "text_editor_code_execution_tool_result"
    }
}
