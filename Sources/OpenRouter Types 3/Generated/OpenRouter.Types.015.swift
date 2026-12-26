public import JSON
public import OpenRouter_Types_1

extension OpenRouter {
    public enum ChatToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case none(String)
        indirect case auto(String)
        indirect case required(String)
        indirect case chatNamedToolChoice(OpenRouter.ChatNamedToolChoice)
        indirect case chatServerToolChoice(OpenRouter.ChatServerToolChoice)
        case other(JSON)
    }
}

extension OpenRouter.ChatToolChoice {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .chatNamedToolChoice(try OpenRouter.ChatNamedToolChoice.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["type"]) { return .chatServerToolChoice(try OpenRouter.ChatServerToolChoice.coder.parse(json: json)) }
                if json.isString && [.string("none")].contains(json) { return .none(try String.coder.parse(json: json)) }
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isString && [.string("required")].contains(json) { return .required(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .none(let value): try String.coder.json(value)
                case .auto(let value): try String.coder.json(value)
                case .required(let value): try String.coder.json(value)
                case .chatNamedToolChoice(let value): try OpenRouter.ChatNamedToolChoice.coder.json(value)
                case .chatServerToolChoice(let value): try OpenRouter.ChatServerToolChoice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
