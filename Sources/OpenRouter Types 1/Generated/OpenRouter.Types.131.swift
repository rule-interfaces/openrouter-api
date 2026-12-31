import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicFileDeleted: Hashable, Sendable, JSON.Coded {
        @Named("_shape")
        public let shape: OpenRouter.AnthropicFileDeleted.Shape
        public var id: String
        public let type: OpenRouter.AnthropicFileDeleted.TypeValue

        public init(id: String) {
            self.id = id
            self.shape = .anthropic
            self.type = .fileDeleted
        }

        private init(shape: OpenRouter.AnthropicFileDeleted.Shape, id: String, type: OpenRouter.AnthropicFileDeleted.TypeValue) {
            self.shape = shape
            self.id = id
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicFileDeleted.Shape {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicFileDeleted.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicFileDeleted {
    public enum Shape: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anthropic
    }
}

extension OpenRouter.AnthropicFileDeleted {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileDeleted = "file_deleted"
    }
}
