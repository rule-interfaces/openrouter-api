public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum FileResponse: Hashable, Sendable, JSON.Coded {
        indirect case openRouterFile(OpenRouter.OpenRouterFile)
        indirect case file(OpenRouter.OpenAIFile)
        indirect case anthropicFile(OpenRouter.AnthropicFile)
        case other(JSON)
    }
}

extension OpenRouter.FileResponse {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["_shape"] == .string("openai") && json["object"] == .string("file") && json["status"] == .string("processed") {
                    return .file(try OpenRouter.OpenAIFile.coder.parse(json: json))
                }
                if json.isObject && json["_shape"] == .string("openrouter") && json["type"] == .string("file") { return .openRouterFile(try OpenRouter.OpenRouterFile.coder.parse(json: json)) }
                if json.isObject && json["_shape"] == .string("anthropic") && json["type"] == .string("file") { return .anthropicFile(try OpenRouter.AnthropicFile.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .openRouterFile(let value): try OpenRouter.OpenRouterFile.coder.json(value)
                case .file(let value): try OpenRouter.OpenAIFile.coder.json(value)
                case .anthropicFile(let value): try OpenRouter.AnthropicFile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
