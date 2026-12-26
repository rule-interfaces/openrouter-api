public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvisorServerToolOpenRouter: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.AdvisorServerToolOpenRouter.TypeValue
        public var parameters: OpenRouter.AdvisorServerToolConfig?

        public init(parameters: OpenRouter.AdvisorServerToolConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterAdvisor
        }

        private init(type: OpenRouter.AdvisorServerToolOpenRouter.TypeValue, parameters: OpenRouter.AdvisorServerToolConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.AdvisorServerToolOpenRouter.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AdvisorServerToolOpenRouter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterAdvisor = "openrouter:advisor"
    }
}
