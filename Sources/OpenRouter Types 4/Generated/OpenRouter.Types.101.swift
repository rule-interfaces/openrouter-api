public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    public enum MessagesToolSearchToolResultContent: Hashable, Sendable, JSON.Coded {
        indirect case messagesToolSearchToolResultError(OpenRouter.MessagesToolSearchToolResultError)
        indirect case messagesToolSearchToolSearchResult(OpenRouter.MessagesToolSearchToolSearchResult)
        case other(JSON)
    }
}

extension OpenRouter.MessagesToolSearchToolResultContent {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("tool_search_tool_result_error") {
                    return .messagesToolSearchToolResultError(try OpenRouter.MessagesToolSearchToolResultError.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_search_tool_search_result") {
                    return .messagesToolSearchToolSearchResult(try OpenRouter.MessagesToolSearchToolSearchResult.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messagesToolSearchToolResultError(let value): try OpenRouter.MessagesToolSearchToolResultError.coder.json(value)
                case .messagesToolSearchToolSearchResult(let value): try OpenRouter.MessagesToolSearchToolSearchResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
