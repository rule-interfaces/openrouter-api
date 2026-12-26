public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePrivateEndpointPromptCaching: Hashable, Sendable, JSON.Coded {
        public var cacheControl: Bool?
        public var promptCacheKey: Bool?

        public init(cacheControl: Bool? = nil, promptCacheKey: Bool? = nil) {
            self.cacheControl = cacheControl
            self.promptCacheKey = promptCacheKey
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateProvider: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var displayName: String
        public var name: String
        public var slug: String
        public var baseUrl: String?

        public init(createdAt: String, displayName: String, name: String, slug: String, baseUrl: String? = nil) {
            self.createdAt = createdAt
            self.displayName = displayName
            self.name = name
            self.slug = slug
            self.baseUrl = baseUrl
        }
    }
}
