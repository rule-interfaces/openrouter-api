public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicTextEditorCodeExecutionCreateResult: Hashable, Sendable, JSON.Coded {
        public var isFileUpdate: Bool
        public let type: OpenRouter.AnthropicTextEditorCodeExecutionCreateResult.TypeValue

        public init(isFileUpdate: Bool) {
            self.isFileUpdate = isFileUpdate
            self.type = .textEditorCodeExecutionCreateResult
        }

        private init(isFileUpdate: Bool, type: OpenRouter.AnthropicTextEditorCodeExecutionCreateResult.TypeValue) {
            self.isFileUpdate = isFileUpdate
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionCreateResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionCreateResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case textEditorCodeExecutionCreateResult = "text_editor_code_execution_create_result"
    }
}
