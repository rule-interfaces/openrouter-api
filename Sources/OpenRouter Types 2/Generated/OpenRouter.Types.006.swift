public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebFetchPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.WebFetchPlugin.Id
        public var allowedDomains: [String]?
        public var blockedDomains: [String]?
        public var maxContentTokens: Int64?
        public var maxUses: Int64?

        public init(allowedDomains: [String]? = nil, blockedDomains: [String]? = nil, maxContentTokens: Int64? = nil, maxUses: Int64? = nil) {
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
            self.maxContentTokens = maxContentTokens
            self.maxUses = maxUses
            self.id = .webFetch
        }

        private init(id: OpenRouter.WebFetchPlugin.Id, allowedDomains: [String]?, blockedDomains: [String]?, maxContentTokens: Int64?, maxUses: Int64?) {
            self.id = id
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
            self.maxContentTokens = maxContentTokens
            self.maxUses = maxUses
        }
    }
}

extension OpenRouter.WebFetchPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.WebFetchPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webFetch = "web-fetch"
    }
}
