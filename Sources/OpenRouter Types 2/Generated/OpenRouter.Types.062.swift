import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenRouterFileDeleted: Hashable, Sendable, JSON.Coded {
        @Named("_shape")
        public let shape: OpenRouter.OpenRouterFileDeleted.Shape
        public var id: String
        public let type: OpenRouter.OpenRouterFileDeleted.TypeValue

        public init(id: String) {
            self.id = id
            self.shape = .openrouter
            self.type = .fileDeleted
        }

        private init(shape: OpenRouter.OpenRouterFileDeleted.Shape, id: String, type: OpenRouter.OpenRouterFileDeleted.TypeValue) {
            self.shape = shape
            self.id = id
            self.type = type
        }
    }
}

extension OpenRouter.OpenRouterFileDeleted.Shape {
    public var description: String { rawValue }
}

extension OpenRouter.OpenRouterFileDeleted.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OpenRouterFileDeleted {
    public enum Shape: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouter
    }
}

extension OpenRouter.OpenRouterFileDeleted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileDeleted = "file_deleted"
    }
}
