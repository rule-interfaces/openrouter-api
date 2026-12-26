import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicFileList: Hashable, Sendable, JSON.Coded {
        @Named("_shape")
        public let shape: OpenRouter.AnthropicFileList.Shape
        public var data: [OpenRouter.AnthropicFile]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenRouter.AnthropicFile], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.shape = .anthropic
        }

        private init(shape: OpenRouter.AnthropicFileList.Shape, data: [OpenRouter.AnthropicFile], hasMore: Bool, firstId: String?, lastId: String?) {
            self.shape = shape
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenRouter.AnthropicFileList.Shape {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicFileList {
    public enum Shape: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anthropic
    }
}
