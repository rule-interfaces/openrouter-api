public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    public enum FileListResponse: Hashable, Sendable, JSON.Coded {
        indirect case openRouterFileList(OpenRouter.OpenRouterFileList)
        indirect case list(OpenRouter.OpenAIFileList)
        indirect case anthropicFileList(OpenRouter.AnthropicFileList)
        case other(JSON)
    }
}

extension OpenRouter.FileListResponse {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["_shape"] == .string("openai") && json["object"] == .string("list") { return .list(try OpenRouter.OpenAIFileList.coder.parse(json: json)) }
                if json.isObject && json["_shape"] == .string("openrouter") { return .openRouterFileList(try OpenRouter.OpenRouterFileList.coder.parse(json: json)) }
                if json.isObject && json["_shape"] == .string("anthropic") { return .anthropicFileList(try OpenRouter.AnthropicFileList.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .openRouterFileList(let value): try OpenRouter.OpenRouterFileList.coder.json(value)
                case .list(let value): try OpenRouter.OpenAIFileList.coder.json(value)
                case .anthropicFileList(let value): try OpenRouter.AnthropicFileList.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
