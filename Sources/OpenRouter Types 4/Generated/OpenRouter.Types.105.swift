public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicToolUseBlock: Hashable, Sendable, JSON.Coded {
        public var caller: OpenRouter.AnthropicCaller
        public var id: String
        public var name: String
        public let type: OpenRouter.AnthropicToolUseBlock.TypeValue
        public var input: JSON?

        public init(caller: OpenRouter.AnthropicCaller, id: String, name: String, input: JSON? = nil) {
            self.caller = caller
            self.id = id
            self.name = name
            self.input = input
            self.type = .toolUse
        }

        private init(caller: OpenRouter.AnthropicCaller, id: String, name: String, type: OpenRouter.AnthropicToolUseBlock.TypeValue, input: JSON?) {
            self.caller = caller
            self.id = id
            self.name = name
            self.type = type
            self.input = input
        }
    }
}

extension OpenRouter.AnthropicToolUseBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolUseBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolUse = "tool_use"
    }
}
