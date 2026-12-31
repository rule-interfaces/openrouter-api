public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateEndpointPromptCaching: Hashable, Sendable, JSON.Coded {
        public var cacheControl: Bool
        public var promptCacheKey: Bool

        public init(cacheControl: Bool, promptCacheKey: Bool) {
            self.cacheControl = cacheControl
            self.promptCacheKey = promptCacheKey
        }
    }
}
