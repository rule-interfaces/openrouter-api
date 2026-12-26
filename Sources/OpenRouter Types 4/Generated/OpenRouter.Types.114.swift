public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ORAnthropicServerToolUseBlock: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let type: OpenRouter.ORAnthropicServerToolUseBlock.TypeValue
        public var caller: OpenRouter.ORAnthropicNullableCaller?
        public var input: JSON?

        public init(id: String, name: String, caller: OpenRouter.ORAnthropicNullableCaller? = nil, input: JSON? = nil) {
            self.id = id
            self.name = name
            self.caller = caller
            self.input = input
            self.type = .serverToolUse
        }

        private init(id: String, name: String, type: OpenRouter.ORAnthropicServerToolUseBlock.TypeValue, caller: OpenRouter.ORAnthropicNullableCaller?, input: JSON?) {
            self.id = id
            self.name = name
            self.type = type
            self.caller = caller
            self.input = input
        }
    }
}

extension OpenRouter.ORAnthropicServerToolUseBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ORAnthropicServerToolUseBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serverToolUse = "server_tool_use"
    }
}
