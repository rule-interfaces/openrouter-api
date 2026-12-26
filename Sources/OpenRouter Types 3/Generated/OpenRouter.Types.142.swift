public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesToolSearchToolSearchResult: Hashable, Sendable, JSON.Coded {
        public var toolReferences: [OpenRouter.MessagesToolSearchToolReference]
        public let type: OpenRouter.MessagesToolSearchToolSearchResult.TypeValue

        public init(toolReferences: [OpenRouter.MessagesToolSearchToolReference]) {
            self.toolReferences = toolReferences
            self.type = .toolSearchToolSearchResult
        }

        private init(toolReferences: [OpenRouter.MessagesToolSearchToolReference], type: OpenRouter.MessagesToolSearchToolSearchResult.TypeValue) {
            self.toolReferences = toolReferences
            self.type = type
        }
    }
}

extension OpenRouter.MessagesToolSearchToolSearchResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesToolSearchToolSearchResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchToolSearchResult = "tool_search_tool_search_result"
    }
}
