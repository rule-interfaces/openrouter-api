public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicWebSearchToolResult: Hashable, Sendable, JSON.Coded {
        public var caller: OpenRouter.AnthropicCaller
        public var content: OpenRouter.AnthropicWebSearchToolResult.Content
        public var toolUseId: String
        public let type: OpenRouter.AnthropicWebSearchToolResult.TypeValue

        public init(caller: OpenRouter.AnthropicCaller, content: OpenRouter.AnthropicWebSearchToolResult.Content, toolUseId: String) {
            self.caller = caller
            self.content = content
            self.toolUseId = toolUseId
            self.type = .webSearchToolResult
        }

        private init(caller: OpenRouter.AnthropicCaller, content: OpenRouter.AnthropicWebSearchToolResult.Content, toolUseId: String, type: OpenRouter.AnthropicWebSearchToolResult.TypeValue) {
            self.caller = caller
            self.content = content
            self.toolUseId = toolUseId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicWebSearchToolResult.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("web_search_tool_result_error") {
                    return .anthropicWebSearchToolResultError(try OpenRouter.AnthropicWebSearchToolResultError.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(OpenRouter.AnthropicWebSearchResult.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(OpenRouter.AnthropicWebSearchResult.coder).json(value)
                case .anthropicWebSearchToolResultError(let value): try OpenRouter.AnthropicWebSearchToolResultError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.AnthropicWebSearchToolResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicWebSearchToolResult {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case list([OpenRouter.AnthropicWebSearchResult])
        indirect case anthropicWebSearchToolResultError(OpenRouter.AnthropicWebSearchToolResultError)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicWebSearchToolResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchToolResult = "web_search_tool_result"
    }
}
