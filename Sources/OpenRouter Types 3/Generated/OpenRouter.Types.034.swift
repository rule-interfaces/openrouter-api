public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchServerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ToolSearchServerTool.TypeValue
        public var parameters: OpenRouter.ToolSearchServerToolConfig?

        public init(parameters: OpenRouter.ToolSearchServerToolConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterToolSearch
        }

        private init(type: OpenRouter.ToolSearchServerTool.TypeValue, parameters: OpenRouter.ToolSearchServerToolConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.ToolSearchServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ToolSearchServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterToolSearch = "openrouter:tool_search"
    }
}
