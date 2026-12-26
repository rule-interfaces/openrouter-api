public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetToolResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ServerToolDetails

        public init(data: OpenRouter.ServerToolDetails) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoModelsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.VideoModel]

        public init(data: [OpenRouter.VideoModel]) {
            self.data = data
        }
    }
}
