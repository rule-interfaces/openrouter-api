public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchServerToolOpenRouter: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.WebSearchServerToolOpenRouter.TypeValue
        public var parameters: OpenRouter.WebSearchServerToolConfig?

        public init(parameters: OpenRouter.WebSearchServerToolConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterWebSearch
        }

        private init(type: OpenRouter.WebSearchServerToolOpenRouter.TypeValue, parameters: OpenRouter.WebSearchServerToolConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.WebSearchServerToolOpenRouter.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.WebSearchServerToolOpenRouter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterWebSearch = "openrouter:web_search"
    }
}
