public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsUsageInputTokensDetails: Hashable, Sendable, JSON.Coded {
        public var cachedTokens: Int64

        public init(cachedTokens: Int64) {
            self.cachedTokens = cachedTokens
        }
    }
}
