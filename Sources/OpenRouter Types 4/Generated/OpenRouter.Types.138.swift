public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum AnthropicCodeExecutionContent: Hashable, Sendable, JSON.Coded {
        indirect case anthropicCodeExecutionToolResultError(OpenRouter.AnthropicCodeExecutionToolResultError)
        indirect case anthropicCodeExecutionResult(OpenRouter.AnthropicCodeExecutionResult)
        indirect case anthropicEncryptedCodeExecutionResult(OpenRouter.AnthropicEncryptedCodeExecutionResult)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicCodeExecutionContent {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("code_execution_result") { return .anthropicCodeExecutionResult(try OpenRouter.AnthropicCodeExecutionResult.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("encrypted_code_execution_result") {
                    return .anthropicEncryptedCodeExecutionResult(try OpenRouter.AnthropicEncryptedCodeExecutionResult.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("code_execution_tool_result_error") {
                    return .anthropicCodeExecutionToolResultError(try OpenRouter.AnthropicCodeExecutionToolResultError.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicCodeExecutionToolResultError(let value): try OpenRouter.AnthropicCodeExecutionToolResultError.coder.json(value)
                case .anthropicCodeExecutionResult(let value): try OpenRouter.AnthropicCodeExecutionResult.coder.json(value)
                case .anthropicEncryptedCodeExecutionResult(let value): try OpenRouter.AnthropicEncryptedCodeExecutionResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
