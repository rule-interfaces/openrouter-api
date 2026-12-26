public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.Model]
        public var links: OpenRouter.ModelsListResponse.Links
        public var totalCount: Int64

        public init(data: [OpenRouter.Model], links: OpenRouter.ModelsListResponse.Links, totalCount: Int64) {
            self.data = data
            self.links = links
            self.totalCount = totalCount
        }
    }
}

extension OpenRouter.ModelsListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
