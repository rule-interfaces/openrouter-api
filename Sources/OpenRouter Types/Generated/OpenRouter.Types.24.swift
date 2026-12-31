public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BashServerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.BashServerTool.TypeValue
        public var parameters: OpenRouter.BashServerToolConfig?

        public init(parameters: OpenRouter.BashServerToolConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterBash
        }

        private init(type: OpenRouter.BashServerTool.TypeValue, parameters: OpenRouter.BashServerToolConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.BashServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.BashServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterBash = "openrouter:bash"
    }
}
