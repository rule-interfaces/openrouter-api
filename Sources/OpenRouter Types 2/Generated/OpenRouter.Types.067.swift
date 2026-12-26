import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIFileDeleted: Hashable, Sendable, JSON.Coded {
        @Named("_shape")
        public let shape: OpenRouter.OpenAIFileDeleted.Shape
        public let deleted: OpenRouter.OpenAIFileDeleted.Deleted
        public var id: String
        public let object: OpenRouter.OpenAIFileDeleted.Object

        public init(id: String) {
            self.id = id
            self.shape = .openai
            self.deleted = .`true`
            self.object = .file
        }

        private init(shape: OpenRouter.OpenAIFileDeleted.Shape, deleted: OpenRouter.OpenAIFileDeleted.Deleted, id: String, object: OpenRouter.OpenAIFileDeleted.Object) {
            self.shape = shape
            self.deleted = deleted
            self.id = id
            self.object = object
        }
    }
}

extension OpenRouter.OpenAIFileDeleted.Shape {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIFileDeleted.Deleted {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension OpenRouter.OpenAIFileDeleted.Object {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIFileDeleted {
    public enum Shape: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openai
    }
}

extension OpenRouter.OpenAIFileDeleted {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension OpenRouter.OpenAIFileDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
