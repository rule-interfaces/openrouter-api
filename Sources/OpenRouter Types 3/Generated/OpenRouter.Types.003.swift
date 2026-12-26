public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListApiKeyTagsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ApiKeyTag]

        public init(data: [OpenRouter.ApiKeyTag]) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyTagResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ApiKeyTag

        public init(data: OpenRouter.ApiKeyTag) {
            self.data = data
        }
    }
}
