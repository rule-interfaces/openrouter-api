public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelAliasTarget: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var slug: String

        public init(name: String, slug: String) {
            self.name = name
            self.slug = slug
        }
    }
}
