public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake)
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
