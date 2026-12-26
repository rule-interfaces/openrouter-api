import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheWriteTokensDetails: Hashable, Sendable, JSON.Coded {
        @Named("ttl_12h_tokens")
        public var ttl12HTokens: Int64?
        @Named("ttl_30m_tokens")
        public var ttl30MTokens: Int64?

        public init(ttl12HTokens: Int64? = nil, ttl30MTokens: Int64? = nil) {
            self.ttl12HTokens = ttl12HTokens
            self.ttl30MTokens = ttl30MTokens
        }
    }
}
