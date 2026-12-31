public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSystemMessage: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.ChatSystemMessage.Content
        public let role: OpenRouter.ChatSystemMessage.Role
        public var configurationUpdate: OpenRouter.ConfigurationUpdate?
        public var name: String?

        public init(content: OpenRouter.ChatSystemMessage.Content, configurationUpdate: OpenRouter.ConfigurationUpdate? = nil, name: String? = nil) {
            self.content = content
            self.configurationUpdate = configurationUpdate
            self.name = name
            self.role = .system
        }

        private init(content: OpenRouter.ChatSystemMessage.Content, role: OpenRouter.ChatSystemMessage.Role, configurationUpdate: OpenRouter.ConfigurationUpdate?, name: String?) {
            self.content = content
            self.role = role
            self.configurationUpdate = configurationUpdate
            self.name = name
        }
    }
}

extension OpenRouter.ChatSystemMessage.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.ChatContentText.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.ChatContentText.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ChatSystemMessage.Role {
    public var description: String { rawValue }
}

extension OpenRouter.ChatSystemMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.ChatContentText])
        case other(JSON)
    }
}

extension OpenRouter.ChatSystemMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}
