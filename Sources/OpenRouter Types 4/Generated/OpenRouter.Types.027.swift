public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionServerToolOpenRouter: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.FusionServerToolOpenRouter.TypeValue
        public var parameters: OpenRouter.FusionServerToolConfig?

        public init(parameters: OpenRouter.FusionServerToolConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterFusion
        }

        private init(type: OpenRouter.FusionServerToolOpenRouter.TypeValue, parameters: OpenRouter.FusionServerToolConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.FusionServerToolOpenRouter.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FusionServerToolOpenRouter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterFusion = "openrouter:fusion"
    }
}
