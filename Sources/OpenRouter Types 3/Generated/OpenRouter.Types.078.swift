import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenRouterFileList: Hashable, Sendable, JSON.Coded {
        @Named("_shape")
        public let shape: OpenRouter.OpenRouterFileList.Shape
        public var data: [OpenRouter.OpenRouterFile]
        public var hasMore: Bool
        public var cursor: String?
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenRouter.OpenRouterFile], hasMore: Bool, cursor: String? = nil, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.cursor = cursor
            self.firstId = firstId
            self.lastId = lastId
            self.shape = .openrouter
        }

        private init(shape: OpenRouter.OpenRouterFileList.Shape, data: [OpenRouter.OpenRouterFile], hasMore: Bool, cursor: String?, firstId: String?, lastId: String?) {
            self.shape = shape
            self.data = data
            self.hasMore = hasMore
            self.cursor = cursor
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenRouter.OpenRouterFileList.Shape {
    public var description: String { rawValue }
}

extension OpenRouter.OpenRouterFileList {
    public enum Shape: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouter
    }
}
