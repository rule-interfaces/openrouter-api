public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ORAnthropicToolSearchResultParam: Hashable, Sendable, JSON.Coded {
        public var content: JSON
        public var toolUseId: String
        public let type: OpenRouter.ORAnthropicToolSearchResultParam.TypeValue

        public init(content: JSON, toolUseId: String) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = .openrouterToolSearchResult
        }

        private init(content: JSON, toolUseId: String, type: OpenRouter.ORAnthropicToolSearchResultParam.TypeValue) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = type
        }
    }
}

extension OpenRouter.ORAnthropicToolSearchResultParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ORAnthropicToolSearchResultParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterToolSearchResult = "openrouter_tool_search_result"
    }
}
