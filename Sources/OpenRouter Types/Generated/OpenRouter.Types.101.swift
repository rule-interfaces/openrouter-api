public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    public enum AnthropicWebFetchContent: Hashable, Sendable, JSON.Coded {
        indirect case anthropicWebFetchToolResultError(OpenRouter.AnthropicWebFetchToolResultError)
        indirect case anthropicWebFetchBlock(OpenRouter.AnthropicWebFetchBlock)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicWebFetchContent {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("web_fetch_result") { return .anthropicWebFetchBlock(try OpenRouter.AnthropicWebFetchBlock.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_fetch_tool_result_error") {
                    return .anthropicWebFetchToolResultError(try OpenRouter.AnthropicWebFetchToolResultError.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicWebFetchToolResultError(let value): try OpenRouter.AnthropicWebFetchToolResultError.coder.json(value)
                case .anthropicWebFetchBlock(let value): try OpenRouter.AnthropicWebFetchBlock.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
