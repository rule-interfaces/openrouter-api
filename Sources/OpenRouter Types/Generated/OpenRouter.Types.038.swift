public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RerankModelsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.RerankModel]
        public var links: OpenRouter.RerankModelsListResponse.Links
        public var totalCount: Int64

        public init(data: [OpenRouter.RerankModel], links: OpenRouter.RerankModelsListResponse.Links, totalCount: Int64) {
            self.data = data
            self.links = links
            self.totalCount = totalCount
        }
    }
}

extension OpenRouter.RerankModelsListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Links: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
