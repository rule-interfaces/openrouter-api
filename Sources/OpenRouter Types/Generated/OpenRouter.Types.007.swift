public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    public enum ChatMessages: Hashable, Sendable, JSON.Coded {
        indirect case chatSystemMessage(OpenRouter.ChatSystemMessage)
        indirect case chatUserMessage(OpenRouter.ChatUserMessage)
        indirect case chatDeveloperMessage(OpenRouter.ChatDeveloperMessage)
        indirect case chatAssistantMessage(OpenRouter.ChatAssistantMessage)
        indirect case chatToolMessage(OpenRouter.ChatToolMessage)
        case other(JSON)
    }
}

extension OpenRouter.ChatMessages {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["role"] == .string("tool") { return .chatToolMessage(try OpenRouter.ChatToolMessage.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("system") { return .chatSystemMessage(try OpenRouter.ChatSystemMessage.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("user") { return .chatUserMessage(try OpenRouter.ChatUserMessage.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("developer") { return .chatDeveloperMessage(try OpenRouter.ChatDeveloperMessage.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("assistant") { return .chatAssistantMessage(try OpenRouter.ChatAssistantMessage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .chatSystemMessage(let value): try OpenRouter.ChatSystemMessage.coder.json(value)
                case .chatUserMessage(let value): try OpenRouter.ChatUserMessage.coder.json(value)
                case .chatDeveloperMessage(let value): try OpenRouter.ChatDeveloperMessage.coder.json(value)
                case .chatAssistantMessage(let value): try OpenRouter.ChatAssistantMessage.coder.json(value)
                case .chatToolMessage(let value): try OpenRouter.ChatToolMessage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
