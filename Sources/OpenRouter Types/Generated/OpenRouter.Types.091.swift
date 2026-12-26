public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicToolSearchToolResult: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.AnthropicToolSearchContent
        public var toolUseId: String
        public let type: OpenRouter.AnthropicToolSearchToolResult.TypeValue

        public init(content: OpenRouter.AnthropicToolSearchContent, toolUseId: String) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = .toolSearchToolResult
        }

        private init(content: OpenRouter.AnthropicToolSearchContent, toolUseId: String, type: OpenRouter.AnthropicToolSearchToolResult.TypeValue) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicToolSearchToolResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolSearchToolResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchToolResult = "tool_search_tool_result"
    }
}
