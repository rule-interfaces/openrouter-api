public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatToolCall: Hashable, Sendable, JSON.Coded {
        public var function: OpenRouter.ChatToolCall.Function
        public var id: String
        public let type: OpenRouter.ChatToolCall.TypeValue

        public init(function: OpenRouter.ChatToolCall.Function, id: String) {
            self.function = function
            self.id = id
            self.type = .function
        }

        private init(function: OpenRouter.ChatToolCall.Function, id: String, type: OpenRouter.ChatToolCall.TypeValue) {
            self.function = function
            self.id = id
            self.type = type
        }
    }
}

extension OpenRouter.ChatToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatToolCall {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var name: String

        public init(arguments: String, name: String) {
            self.arguments = arguments
            self.name = name
        }
    }
}

extension OpenRouter.ChatToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
