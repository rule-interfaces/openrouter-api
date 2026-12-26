public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeferredBm25Search: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.DeferredBm25Search.TypeValue
        public var maxResults: Int64?
        public var missSources: Bool?
        public var siblings: Bool?
        public var spread: Bool?

        public init(maxResults: Int64? = nil, missSources: Bool? = nil, siblings: Bool? = nil, spread: Bool? = nil) {
            self.maxResults = maxResults
            self.missSources = missSources
            self.siblings = siblings
            self.spread = spread
            self.type = .bm25
        }

        private init(type: OpenRouter.DeferredBm25Search.TypeValue, maxResults: Int64?, missSources: Bool?, siblings: Bool?, spread: Bool?) {
            self.type = type
            self.maxResults = maxResults
            self.missSources = missSources
            self.siblings = siblings
            self.spread = spread
        }
    }
}

extension OpenRouter.DeferredBm25Search.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DeferredBm25Search {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bm25
    }
}
