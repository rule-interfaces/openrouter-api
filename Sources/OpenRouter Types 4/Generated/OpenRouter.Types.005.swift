public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.WebSearchPlugin.Id
        public var enabled: Bool?
        public var engine: OpenRouter.WebSearchPlugin.Engine?
        public var excludeDomains: [String]?
        public var includeDomains: [String]?
        public var maxResults: Int64?
        public var maxUses: Int64?
        public var mode: OpenRouter.WebSearchPlugin.Mode?
        public var searchPrompt: String?
        public var userLocation: OpenRouter.WebSearchPlugin.UserLocation?
        public var xSearch: OpenRouter.XSearchOptions?

        public init(
            enabled: Bool? = nil,
            engine: OpenRouter.WebSearchPlugin.Engine? = nil,
            excludeDomains: [String]? = nil,
            includeDomains: [String]? = nil,
            maxResults: Int64? = nil,
            maxUses: Int64? = nil,
            mode: OpenRouter.WebSearchPlugin.Mode? = nil,
            searchPrompt: String? = nil,
            userLocation: OpenRouter.WebSearchPlugin.UserLocation? = nil,
            xSearch: OpenRouter.XSearchOptions? = nil
        ) {
            self.enabled = enabled
            self.engine = engine
            self.excludeDomains = excludeDomains
            self.includeDomains = includeDomains
            self.maxResults = maxResults
            self.maxUses = maxUses
            self.mode = mode
            self.searchPrompt = searchPrompt
            self.userLocation = userLocation
            self.xSearch = xSearch
            self.id = .web
        }

        private init(
            id: OpenRouter.WebSearchPlugin.Id,
            enabled: Bool?,
            engine: OpenRouter.WebSearchPlugin.Engine?,
            excludeDomains: [String]?,
            includeDomains: [String]?,
            maxResults: Int64?,
            maxUses: Int64?,
            mode: OpenRouter.WebSearchPlugin.Mode?,
            searchPrompt: String?,
            userLocation: OpenRouter.WebSearchPlugin.UserLocation?,
            xSearch: OpenRouter.XSearchOptions?
        ) {
            self.id = id
            self.enabled = enabled
            self.engine = engine
            self.excludeDomains = excludeDomains
            self.includeDomains = includeDomains
            self.maxResults = maxResults
            self.maxUses = maxUses
            self.mode = mode
            self.searchPrompt = searchPrompt
            self.userLocation = userLocation
            self.xSearch = xSearch
        }
    }
}

extension OpenRouter.WebSearchPlugin.Engine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "native": .native
            case "exa": .exa
            case "firecrawl": .firecrawl
            case "parallel": .parallel
            case "perplexity": .perplexity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .native: "native"
        case .exa: "exa"
        case .firecrawl: "firecrawl"
        case .parallel: "parallel"
        case .perplexity: "perplexity"
        case .other(let value): value
        }
    }
}

extension OpenRouter.WebSearchPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.WebSearchPlugin.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "instant": .instant
            case "fast": .fast
            case "auto": .auto
            case "deep-lite": .deepLite
            case "deep": .deep
            case "deep-reasoning": .deepReasoning
            case "turbo": .turbo
            case "basic": .basic
            case "advanced": .advanced
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .instant: "instant"
        case .fast: "fast"
        case .auto: "auto"
        case .deepLite: "deep-lite"
        case .deep: "deep"
        case .deepReasoning: "deep-reasoning"
        case .turbo: "turbo"
        case .basic: "basic"
        case .advanced: "advanced"
        case .other(let value): value
        }
    }
}

extension OpenRouter.WebSearchPlugin.UserLocation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.WebSearchPlugin.UserLocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case approximate
    }
}

extension OpenRouter.WebSearchPlugin {
    public enum Engine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case native
        case exa
        case firecrawl
        case parallel
        case perplexity
        case other(String)
    }
}

extension OpenRouter.WebSearchPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case web
    }
}

extension OpenRouter.WebSearchPlugin {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case instant
        case fast
        case auto
        case deepLite
        case deep
        case deepReasoning
        case turbo
        case basic
        case advanced
        case other(String)
    }
}

extension OpenRouter.WebSearchPlugin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserLocation: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.WebSearchPlugin.UserLocation.TypeValue
        public var city: String?
        public var country: String?
        public var region: String?
        public var timezone: String?

        public init(city: String? = nil, country: String? = nil, region: String? = nil, timezone: String? = nil) {
            self.city = city
            self.country = country
            self.region = region
            self.timezone = timezone
            self.type = .approximate
        }

        private init(type: OpenRouter.WebSearchPlugin.UserLocation.TypeValue, city: String?, country: String?, region: String?, timezone: String?) {
            self.type = type
            self.city = city
            self.country = country
            self.region = region
            self.timezone = timezone
        }
    }
}
