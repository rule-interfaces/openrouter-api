public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpServerToolOpenRouter: Hashable, Sendable, JSON.Coded {
        public var parameters: OpenRouter.McpServerToolParameters
        public let type: OpenRouter.McpServerToolOpenRouter.TypeValue

        public init(parameters: OpenRouter.McpServerToolParameters) {
            self.parameters = parameters
            self.type = .openrouterMcp
        }

        private init(parameters: OpenRouter.McpServerToolParameters, type: OpenRouter.McpServerToolOpenRouter.TypeValue) {
            self.parameters = parameters
            self.type = type
        }
    }
}

extension OpenRouter.McpServerToolOpenRouter.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.McpServerToolOpenRouter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterMcp = "openrouter:mcp"
    }
}
