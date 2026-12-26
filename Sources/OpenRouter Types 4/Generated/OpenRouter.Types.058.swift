public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesMcpToolResultBlock: Hashable, Sendable, JSON.Coded {
        public var toolUseId: String
        public let type: OpenRouter.MessagesMcpToolResultBlock.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var content: OpenRouter.MessagesMcpToolResultBlock.Content?
        public var isError: Bool?

        public init(toolUseId: String, cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil, content: OpenRouter.MessagesMcpToolResultBlock.Content? = nil, isError: Bool? = nil) {
            self.toolUseId = toolUseId
            self.cacheControl = cacheControl
            self.content = content
            self.isError = isError
            self.type = .mcpToolResult
        }

        private init(
            toolUseId: String,
            type: OpenRouter.MessagesMcpToolResultBlock.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            content: OpenRouter.MessagesMcpToolResultBlock.Content?,
            isError: Bool?
        ) {
            self.toolUseId = toolUseId
            self.type = type
            self.cacheControl = cacheControl
            self.content = content
            self.isError = isError
        }
    }
}

extension OpenRouter.MessagesMcpToolResultBlock.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.AnthropicTextBlockParam.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.AnthropicTextBlockParam.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.MessagesMcpToolResultBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesMcpToolResultBlock {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.AnthropicTextBlockParam])
        case other(JSON)
    }
}

extension OpenRouter.MessagesMcpToolResultBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolResult = "mcp_tool_result"
    }
}
