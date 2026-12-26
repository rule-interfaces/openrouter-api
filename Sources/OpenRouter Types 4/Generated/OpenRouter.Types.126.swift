public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum AnthropicBashCodeExecutionContent: Hashable, Sendable, JSON.Coded {
        indirect case anthropicBashCodeExecutionToolResultError(OpenRouter.AnthropicBashCodeExecutionToolResultError)
        indirect case anthropicBashCodeExecutionResult(OpenRouter.AnthropicBashCodeExecutionResult)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicBashCodeExecutionContent {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("bash_code_execution_result") {
                    return .anthropicBashCodeExecutionResult(try OpenRouter.AnthropicBashCodeExecutionResult.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("bash_code_execution_tool_result_error") {
                    return .anthropicBashCodeExecutionToolResultError(try OpenRouter.AnthropicBashCodeExecutionToolResultError.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicBashCodeExecutionToolResultError(let value): try OpenRouter.AnthropicBashCodeExecutionToolResultError.coder.json(value)
                case .anthropicBashCodeExecutionResult(let value): try OpenRouter.AnthropicBashCodeExecutionResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
