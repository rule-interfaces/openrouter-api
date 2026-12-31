public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesSearchModelsServerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.MessagesSearchModelsServerTool.TypeValue
        public var parameters: OpenRouter.SearchModelsServerToolConfig?

        public init(parameters: OpenRouter.SearchModelsServerToolConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterExperimentalSearchModels
        }

        private init(type: OpenRouter.MessagesSearchModelsServerTool.TypeValue, parameters: OpenRouter.SearchModelsServerToolConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.MessagesSearchModelsServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesSearchModelsServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterExperimentalSearchModels = "openrouter:experimental__search_models"
    }
}
