public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicToolSearchResult: Hashable, Sendable, JSON.Coded {
        public var toolReferences: [OpenRouter.AnthropicToolReference]
        public let type: OpenRouter.AnthropicToolSearchResult.TypeValue

        public init(toolReferences: [OpenRouter.AnthropicToolReference]) {
            self.toolReferences = toolReferences
            self.type = .toolSearchToolSearchResult
        }

        private init(toolReferences: [OpenRouter.AnthropicToolReference], type: OpenRouter.AnthropicToolSearchResult.TypeValue) {
            self.toolReferences = toolReferences
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicToolSearchResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicToolSearchResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchToolSearchResult = "tool_search_tool_search_result"
    }
}
