public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenerationServerToolOpenRouter: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ImageGenerationServerToolOpenRouter.TypeValue
        public var parameters: OpenRouter.ImageGenerationServerToolConfig?

        public init(parameters: OpenRouter.ImageGenerationServerToolConfig? = nil) {
            self.parameters = parameters
            self.type = .openrouterImageGeneration
        }

        private init(type: OpenRouter.ImageGenerationServerToolOpenRouter.TypeValue, parameters: OpenRouter.ImageGenerationServerToolConfig?) {
            self.type = type
            self.parameters = parameters
        }
    }
}

extension OpenRouter.ImageGenerationServerToolOpenRouter.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ImageGenerationServerToolOpenRouter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterImageGeneration = "openrouter:image_generation"
    }
}
