public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatUserMessage: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.ChatUserMessage.Content
        public let role: OpenRouter.ChatUserMessage.Role
        public var name: String?

        public init(content: OpenRouter.ChatUserMessage.Content, name: String? = nil) {
            self.content = content
            self.name = name
            self.role = .user
        }

        private init(content: OpenRouter.ChatUserMessage.Content, role: OpenRouter.ChatUserMessage.Role, name: String?) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension OpenRouter.ChatUserMessage.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.ChatContentItems.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.ChatContentItems.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ChatUserMessage.Role {
    public var description: String { rawValue }
}

extension OpenRouter.ChatUserMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.ChatContentItems])
        case other(JSON)
    }
}

extension OpenRouter.ChatUserMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
