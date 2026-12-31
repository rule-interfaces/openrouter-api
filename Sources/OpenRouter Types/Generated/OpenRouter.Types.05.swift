public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake)
    public struct BatchListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.BatchListItem]
        public var hasMore: Bool
        public let object: OpenRouter.BatchListResponse.Object
        public var firstId: String?
        public var lastId: String?

        public init(data: [OpenRouter.BatchListItem], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
            self.object = .list
        }

        private init(data: [OpenRouter.BatchListItem], hasMore: Bool, object: OpenRouter.BatchListResponse.Object, firstId: String?, lastId: String?) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenRouter.BatchListResponse.Object {
    public var description: String { rawValue }
}

extension OpenRouter.BatchListResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
