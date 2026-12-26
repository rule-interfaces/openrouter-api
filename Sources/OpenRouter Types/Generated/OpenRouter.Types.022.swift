public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageModelEndpointsResponse: Hashable, Sendable, JSON.Coded {
        public var endpoints: [OpenRouter.ImageEndpoint]
        public var id: String

        public init(endpoints: [OpenRouter.ImageEndpoint], id: String) {
            self.endpoints = endpoints
            self.id = id
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageModelsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ImageModelListItem]

        public init(data: [OpenRouter.ImageModelListItem]) {
            self.data = data
        }
    }
}
