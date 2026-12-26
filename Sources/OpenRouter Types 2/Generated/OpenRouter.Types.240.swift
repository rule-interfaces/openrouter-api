public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpProtocolError: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public let type: OpenRouter.McpProtocolError.TypeValue

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
            self.type = .mcpProtocolError
        }

        private init(code: Int64, message: String, type: OpenRouter.McpProtocolError.TypeValue) {
            self.code = code
            self.message = message
            self.type = type
        }
    }
}

extension OpenRouter.McpProtocolError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.McpProtocolError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpProtocolError = "mcp_protocol_error"
    }
}
