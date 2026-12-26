public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesToolSearchToolResultBlock: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.MessagesToolSearchToolResultContent
        public var toolUseId: String
        public let type: OpenRouter.MessagesToolSearchToolResultBlock.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?

        public init(content: OpenRouter.MessagesToolSearchToolResultContent, toolUseId: String, cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil) {
            self.content = content
            self.toolUseId = toolUseId
            self.cacheControl = cacheControl
            self.type = .toolSearchToolResult
        }

        private init(
            content: OpenRouter.MessagesToolSearchToolResultContent,
            toolUseId: String,
            type: OpenRouter.MessagesToolSearchToolResultBlock.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?
        ) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = type
            self.cacheControl = cacheControl
        }
    }
}

extension OpenRouter.MessagesToolSearchToolResultBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesToolSearchToolResultBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchToolResult = "tool_search_tool_result"
    }
}
