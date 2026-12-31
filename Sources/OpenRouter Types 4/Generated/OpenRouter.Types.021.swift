public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenRouterWebSearchServerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.OpenRouterWebSearchServerTool.TypeValue
        public var parameters: OpenRouter.WebSearchConfig?

        public init(parameters: OpenRouter.WebSearchConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterWebSearch
        }

        private init(type: OpenRouter.OpenRouterWebSearchServerTool.TypeValue, parameters: OpenRouter.WebSearchConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.OpenRouterWebSearchServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OpenRouterWebSearchServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterWebSearch = "openrouter:web_search"
    }
}
