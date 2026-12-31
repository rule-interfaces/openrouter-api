public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerToolNativeModel: Hashable, Sendable, JSON.Coded {
        public var providers: [String]
        public var slug: String

        public init(providers: [String], slug: String) {
            self.providers = providers
            self.slug = slug
        }
    }
}
