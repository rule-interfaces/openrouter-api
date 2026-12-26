public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebFetchServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var allowedDomains: [String]?
        public var blockedDomains: [String]?
        public var engine: OpenRouter.WebFetchServerToolConfig.Engine?
        public var maxContentTokens: Int64?
        public var maxUses: Int64?

        public init(
            allowedDomains: [String]? = nil,
            blockedDomains: [String]? = nil,
            engine: OpenRouter.WebFetchServerToolConfig.Engine? = nil,
            maxContentTokens: Int64? = nil,
            maxUses: Int64? = nil
        ) {
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
            self.engine = engine
            self.maxContentTokens = maxContentTokens
            self.maxUses = maxUses
        }
    }
}

extension OpenRouter.WebFetchServerToolConfig.Engine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "native": .native
            case "openrouter": .openrouter
            case "exa": .exa
            case "parallel": .parallel
            case "firecrawl": .firecrawl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .native: "native"
        case .openrouter: "openrouter"
        case .exa: "exa"
        case .parallel: "parallel"
        case .firecrawl: "firecrawl"
        case .other(let value): value
        }
    }
}

extension OpenRouter.WebFetchServerToolConfig {
    public enum Engine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case native
        case openrouter
        case exa
        case parallel
        case firecrawl
        case other(String)
    }
}
