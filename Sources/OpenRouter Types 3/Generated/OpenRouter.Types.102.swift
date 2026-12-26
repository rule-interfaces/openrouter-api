public import JSON
public import OpenRouter_Types_1

extension OpenRouter {
    public enum Formats: Hashable, Sendable, JSON.Coded {
        indirect case formatTextConfig(OpenRouter.FormatTextConfig)
        indirect case formatJsonObjectConfig(OpenRouter.FormatJsonObjectConfig)
        indirect case formatJsonSchemaConfig(OpenRouter.FormatJsonSchemaConfig)
        case other(JSON)
    }
}

extension OpenRouter.Formats {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .formatJsonSchemaConfig(try OpenRouter.FormatJsonSchemaConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .formatTextConfig(try OpenRouter.FormatTextConfig.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("json_object") { return .formatJsonObjectConfig(try OpenRouter.FormatJsonObjectConfig.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .formatTextConfig(let value): try OpenRouter.FormatTextConfig.coder.json(value)
                case .formatJsonObjectConfig(let value): try OpenRouter.FormatJsonObjectConfig.coder.json(value)
                case .formatJsonSchemaConfig(let value): try OpenRouter.FormatJsonSchemaConfig.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
