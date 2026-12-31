public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebFetchServerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.WebFetchServerTool.TypeValue
        public var parameters: OpenRouter.WebFetchServerToolConfig?

        public init(parameters: OpenRouter.WebFetchServerToolConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterWebFetch
        }

        private init(type: OpenRouter.WebFetchServerTool.TypeValue, parameters: OpenRouter.WebFetchServerToolConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.WebFetchServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.WebFetchServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterWebFetch = "openrouter:web_fetch"
    }
}
