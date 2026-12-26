public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlignmentChatToolCall: Hashable, Sendable, JSON.Coded {
        public var function: OpenRouter.AlignmentChatToolCall.Function
        public var id: String
        public let type: OpenRouter.AlignmentChatToolCall.TypeValue

        public init(function: OpenRouter.AlignmentChatToolCall.Function, id: String) {
            self.function = function
            self.id = id
            self.type = .function
        }

        private init(function: OpenRouter.AlignmentChatToolCall.Function, id: String, type: OpenRouter.AlignmentChatToolCall.TypeValue) {
            self.function = function
            self.id = id
            self.type = type
        }
    }
}

extension OpenRouter.AlignmentChatToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AlignmentChatToolCall {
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

extension OpenRouter.AlignmentChatToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
