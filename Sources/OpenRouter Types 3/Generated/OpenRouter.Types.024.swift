public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum FileDeleteResponse: Hashable, Sendable, JSON.Coded {
        indirect case openRouterFileDeleted(OpenRouter.OpenRouterFileDeleted)
        indirect case deletedFile(OpenRouter.OpenAIFileDeleted)
        indirect case anthropicFileDeleted(OpenRouter.AnthropicFileDeleted)
        case other(JSON)
    }
}

extension OpenRouter.FileDeleteResponse {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["_shape"] == .string("openai") && json["deleted"] == .bool(true) && json["object"] == .string("file") {
                    return .deletedFile(try OpenRouter.OpenAIFileDeleted.coder.parse(json: json))
                }
                if json.isObject && json["_shape"] == .string("openrouter") && json["type"] == .string("file_deleted") {
                    return .openRouterFileDeleted(try OpenRouter.OpenRouterFileDeleted.coder.parse(json: json))
                }
                if json.isObject && json["_shape"] == .string("anthropic") && json["type"] == .string("file_deleted") {
                    return .anthropicFileDeleted(try OpenRouter.AnthropicFileDeleted.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .openRouterFileDeleted(let value): try OpenRouter.OpenRouterFileDeleted.coder.json(value)
                case .deletedFile(let value): try OpenRouter.OpenAIFileDeleted.coder.json(value)
                case .anthropicFileDeleted(let value): try OpenRouter.AnthropicFileDeleted.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
