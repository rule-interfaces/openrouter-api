public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchDomainFilter: Hashable, Sendable, JSON.Coded {
        public var allowedDomains: [String]?
        public var blockedDomains: [String]?
        public var excludedDomains: [String]?

        public init(allowedDomains: [String]? = nil, blockedDomains: [String]? = nil, excludedDomains: [String]? = nil) {
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
            self.excludedDomains = excludedDomains
        }
    }
}
