public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatToolMessage: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.ChatToolMessage.Content
        public let role: OpenRouter.ChatToolMessage.Role
        public var toolCallId: String

        public init(content: OpenRouter.ChatToolMessage.Content, toolCallId: String) {
            self.content = content
            self.toolCallId = toolCallId
            self.role = .tool
        }

        private init(content: OpenRouter.ChatToolMessage.Content, role: OpenRouter.ChatToolMessage.Role, toolCallId: String) {
            self.content = content
            self.role = role
            self.toolCallId = toolCallId
        }
    }
}

extension OpenRouter.ChatToolMessage.Content {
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

extension OpenRouter.ChatToolMessage.Role {
    public var description: String { rawValue }
}

extension OpenRouter.ChatToolMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.ChatContentItems])
        case other(JSON)
    }
}

extension OpenRouter.ChatToolMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tool
    }
}
