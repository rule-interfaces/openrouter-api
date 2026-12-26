public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatStreamToolCall: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var function: OpenRouter.ChatStreamToolCall.Function?
        public var id: String?
        public var type: String?

        public init(index: Int64, function: OpenRouter.ChatStreamToolCall.Function? = nil, id: String? = nil, type: String? = nil) {
            self.index = index
            self.function = function
            self.id = id
            self.type = type
        }
    }
}

extension OpenRouter.ChatStreamToolCall {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var arguments: String?
        public var name: String?

        public init(arguments: String? = nil, name: String? = nil) {
            self.arguments = arguments
            self.name = name
        }
    }
}
