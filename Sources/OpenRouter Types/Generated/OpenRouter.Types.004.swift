public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchResultsPageResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.BatchResult]
        public var hasMore: Bool
        public let object: OpenRouter.BatchResultsPageResponse.Object
        public var nextCursor: String?

        public init(data: [OpenRouter.BatchResult], hasMore: Bool, nextCursor: String? = nil) {
            self.data = data
            self.hasMore = hasMore
            self.nextCursor = nextCursor
            self.object = .list
        }

        private init(data: [OpenRouter.BatchResult], hasMore: Bool, object: OpenRouter.BatchResultsPageResponse.Object, nextCursor: String?) {
            self.data = data
            self.hasMore = hasMore
            self.object = object
            self.nextCursor = nextCursor
        }
    }
}

extension OpenRouter.BatchResultsPageResponse.Object {
    public var description: String { rawValue }
}

extension OpenRouter.BatchResultsPageResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
