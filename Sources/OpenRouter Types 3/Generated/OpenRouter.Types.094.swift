public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesMcpToolUseBlock: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var serverName: String
        public let type: OpenRouter.MessagesMcpToolUseBlock.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var input: JSON?

        public init(id: String, name: String, serverName: String, cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil, input: JSON? = nil) {
            self.id = id
            self.name = name
            self.serverName = serverName
            self.cacheControl = cacheControl
            self.input = input
            self.type = .mcpToolUse
        }

        private init(id: String, name: String, serverName: String, type: OpenRouter.MessagesMcpToolUseBlock.TypeValue, cacheControl: OpenRouter.AnthropicCacheControlDirective?, input: JSON?) {
            self.id = id
            self.name = name
            self.serverName = serverName
            self.type = type
            self.cacheControl = cacheControl
            self.input = input
        }
    }
}

extension OpenRouter.MessagesMcpToolUseBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesMcpToolUseBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolUse = "mcp_tool_use"
    }
}
