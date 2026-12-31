public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatNamedToolChoice: Hashable, Sendable, JSON.Coded {
        public var function: OpenRouter.ChatNamedToolChoice.Function
        public let type: OpenRouter.ChatNamedToolChoice.TypeValue

        public init(function: OpenRouter.ChatNamedToolChoice.Function) {
            self.function = function
            self.type = .function
        }

        private init(function: OpenRouter.ChatNamedToolChoice.Function, type: OpenRouter.ChatNamedToolChoice.TypeValue) {
            self.function = function
            self.type = type
        }
    }
}

extension OpenRouter.ChatNamedToolChoice.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatNamedToolChoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension OpenRouter.ChatNamedToolChoice {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
