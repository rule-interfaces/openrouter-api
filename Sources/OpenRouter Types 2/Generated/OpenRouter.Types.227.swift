public import JSON
public import OpenRouter_Types_1

extension OpenRouter {
    public enum AnthropicTextEditorCodeExecutionContent: Hashable, Sendable, JSON.Coded {
        indirect case anthropicTextEditorCodeExecutionToolResultError(OpenRouter.AnthropicTextEditorCodeExecutionToolResultError)
        indirect case anthropicTextEditorCodeExecutionViewResult(OpenRouter.AnthropicTextEditorCodeExecutionViewResult)
        indirect case anthropicTextEditorCodeExecutionCreateResult(OpenRouter.AnthropicTextEditorCodeExecutionCreateResult)
        indirect case anthropicTextEditorCodeExecutionStrReplaceResult(OpenRouter.AnthropicTextEditorCodeExecutionStrReplaceResult)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicTextEditorCodeExecutionContent {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text_editor_code_execution_view_result") {
                    return .anthropicTextEditorCodeExecutionViewResult(try OpenRouter.AnthropicTextEditorCodeExecutionViewResult.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text_editor_code_execution_tool_result_error") {
                    return .anthropicTextEditorCodeExecutionToolResultError(try OpenRouter.AnthropicTextEditorCodeExecutionToolResultError.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text_editor_code_execution_create_result") {
                    return .anthropicTextEditorCodeExecutionCreateResult(try OpenRouter.AnthropicTextEditorCodeExecutionCreateResult.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("text_editor_code_execution_str_replace_result") {
                    return .anthropicTextEditorCodeExecutionStrReplaceResult(try OpenRouter.AnthropicTextEditorCodeExecutionStrReplaceResult.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicTextEditorCodeExecutionToolResultError(let value): try OpenRouter.AnthropicTextEditorCodeExecutionToolResultError.coder.json(value)
                case .anthropicTextEditorCodeExecutionViewResult(let value): try OpenRouter.AnthropicTextEditorCodeExecutionViewResult.coder.json(value)
                case .anthropicTextEditorCodeExecutionCreateResult(let value): try OpenRouter.AnthropicTextEditorCodeExecutionCreateResult.coder.json(value)
                case .anthropicTextEditorCodeExecutionStrReplaceResult(let value): try OpenRouter.AnthropicTextEditorCodeExecutionStrReplaceResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
