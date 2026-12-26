public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerFileListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ContainerFile]
        public var hasMore: Bool
        public let object: OpenRouter.ContainerFileListResponse.Object
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenRouter.ContainerFile], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.object = .list
        }

        private init(data: [OpenRouter.ContainerFile], hasMore: Bool, object: OpenRouter.ContainerFileListResponse.Object, firstId: String?, lastId: String?) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenRouter.ContainerFileListResponse.Object {
    public var description: String { rawValue }
}

extension OpenRouter.ContainerFileListResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
