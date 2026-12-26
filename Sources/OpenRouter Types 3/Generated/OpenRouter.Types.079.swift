import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIFileList: Hashable, Sendable, JSON.Coded {
        @Named("_shape")
        public let shape: OpenRouter.OpenAIFileList.Shape
        public var data: [OpenRouter.OpenAIFile]
        public var hasMore: Bool
        public let object: OpenRouter.OpenAIFileList.Object
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenRouter.OpenAIFile], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.shape = .openai
            self.object = .list
        }

        private init(shape: OpenRouter.OpenAIFileList.Shape, data: [OpenRouter.OpenAIFile], hasMore: Bool, object: OpenRouter.OpenAIFileList.Object, firstId: String?, lastId: String?) {
            self.shape = shape
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenRouter.OpenAIFileList.Shape {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIFileList.Object {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIFileList {
    public enum Shape: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openai
    }
}

extension OpenRouter.OpenAIFileList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
