public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpToolExecutionError: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.McpToolExecutionError.TypeValue
        public var content: JSON?

        public init(content: JSON? = nil) {
            self.content = content
            self.type = .mcpToolExecutionError
        }

        private init(type: OpenRouter.McpToolExecutionError.TypeValue, content: JSON?) {
            self.type = type
            self.content = content
        }
    }
}

extension OpenRouter.McpToolExecutionError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.McpToolExecutionError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolExecutionError = "mcp_tool_execution_error"
    }
}
