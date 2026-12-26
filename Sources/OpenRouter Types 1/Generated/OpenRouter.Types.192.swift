public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeferredRegexSearch: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.DeferredRegexSearch.TypeValue
        public var maxResults: Int64?
        public var missSources: Bool?
        public var siblings: Bool?

        public init(maxResults: Int64? = nil, missSources: Bool? = nil, siblings: Bool? = nil) {
            self.maxResults = maxResults
            self.missSources = missSources
            self.siblings = siblings
            self.type = .regex
        }

        private init(type: OpenRouter.DeferredRegexSearch.TypeValue, maxResults: Int64?, missSources: Bool?, siblings: Bool?) {
            self.type = type
            self.maxResults = maxResults
            self.missSources = missSources
            self.siblings = siblings
        }
    }
}

extension OpenRouter.DeferredRegexSearch.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DeferredRegexSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case regex
    }
}
