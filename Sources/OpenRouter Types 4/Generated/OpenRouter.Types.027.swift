public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubagentServerToolOpenRouter: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.SubagentServerToolOpenRouter.TypeValue
        public var parameters: OpenRouter.SubagentServerToolConfig?

        public init(parameters: OpenRouter.SubagentServerToolConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterSubagent
        }

        private init(type: OpenRouter.SubagentServerToolOpenRouter.TypeValue, parameters: OpenRouter.SubagentServerToolConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.SubagentServerToolOpenRouter.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SubagentServerToolOpenRouter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterSubagent = "openrouter:subagent"
    }
}
