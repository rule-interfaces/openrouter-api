public import JSON
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    public enum McpToolCallError: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case mcpProtocolError(OpenRouter.McpProtocolError)
        indirect case mcpToolExecutionError(OpenRouter.McpToolExecutionError)
        indirect case mcpHttpError(OpenRouter.McpHttpError)
        case other(JSON)
    }
}

extension OpenRouter.McpToolCallError {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp_protocol_error") { return .mcpProtocolError(try OpenRouter.McpProtocolError.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("http_error") { return .mcpHttpError(try OpenRouter.McpHttpError.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_tool_execution_error") { return .mcpToolExecutionError(try OpenRouter.McpToolExecutionError.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .mcpProtocolError(let value): try OpenRouter.McpProtocolError.coder.json(value)
                case .mcpToolExecutionError(let value): try OpenRouter.McpToolExecutionError.coder.json(value)
                case .mcpHttpError(let value): try OpenRouter.McpHttpError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
