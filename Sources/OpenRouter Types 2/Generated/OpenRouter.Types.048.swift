public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StopServerToolsWhenHasToolCall: Hashable, Sendable, JSON.Coded {
        public var toolName: String
        public let type: OpenRouter.StopServerToolsWhenHasToolCall.TypeValue

        public init(toolName: String) {
            self.toolName = toolName
            self.type = .hasToolCall
        }

        private init(toolName: String, type: OpenRouter.StopServerToolsWhenHasToolCall.TypeValue) {
            self.toolName = toolName
            self.type = type
        }
    }
}

extension OpenRouter.StopServerToolsWhenHasToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.StopServerToolsWhenHasToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hasToolCall = "has_tool_call"
    }
}
