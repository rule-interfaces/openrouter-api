public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShellServerToolOpenRouter: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ShellServerToolOpenRouter.TypeValue
        public var parameters: OpenRouter.ShellServerToolConfig?

        public init(parameters: OpenRouter.ShellServerToolConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterShell
        }

        private init(type: OpenRouter.ShellServerToolOpenRouter.TypeValue, parameters: OpenRouter.ShellServerToolConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.ShellServerToolOpenRouter.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ShellServerToolOpenRouter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterShell = "openrouter:shell"
    }
}
