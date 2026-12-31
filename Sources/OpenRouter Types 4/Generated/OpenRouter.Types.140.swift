public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum AnthropicToolSearchContent: Hashable, Sendable, JSON.Coded {
        indirect case anthropicToolSearchResultError(OpenRouter.AnthropicToolSearchResultError)
        indirect case anthropicToolSearchResult(OpenRouter.AnthropicToolSearchResult)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicToolSearchContent {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("tool_search_tool_result_error") {
                    return .anthropicToolSearchResultError(try OpenRouter.AnthropicToolSearchResultError.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_search_tool_search_result") { return .anthropicToolSearchResult(try OpenRouter.AnthropicToolSearchResult.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicToolSearchResultError(let value): try OpenRouter.AnthropicToolSearchResultError.coder.json(value)
                case .anthropicToolSearchResult(let value): try OpenRouter.AnthropicToolSearchResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
