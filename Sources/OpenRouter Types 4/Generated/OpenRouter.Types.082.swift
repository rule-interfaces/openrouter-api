public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchServerToolConfig: Hashable, Sendable, JSON.Coded {
        public var allowUncappedNative: Bool?
        public var allowedDomains: [String]?
        public var engine: OpenRouter.WebSearchServerToolConfig.Engine?
        public var excludeDomains: [String]?
        public var excludedDomains: [String]?
        public var includeDomains: [String]?
        public var maxCharacters: Int64?
        public var maxResults: Int64?
        public var maxTotalResults: Int64?
        public var maxUses: Int64?
        public var mode: OpenRouter.WebSearchServerToolConfig.Mode?
        public var searchContextSize: OpenRouter.WebSearchServerToolConfig.SearchContextSize?
        public var userLocation: OpenRouter.WebSearchUserLocationServerTool?
        public var xSearch: OpenRouter.XSearchOptions?

        public init(
            allowUncappedNative: Bool? = nil,
            allowedDomains: [String]? = nil,
            engine: OpenRouter.WebSearchServerToolConfig.Engine? = nil,
            excludeDomains: [String]? = nil,
            excludedDomains: [String]? = nil,
            includeDomains: [String]? = nil,
            maxCharacters: Int64? = nil,
            maxResults: Int64? = nil,
            maxTotalResults: Int64? = nil,
            maxUses: Int64? = nil,
            mode: OpenRouter.WebSearchServerToolConfig.Mode? = nil,
            searchContextSize: OpenRouter.WebSearchServerToolConfig.SearchContextSize? = nil,
            userLocation: OpenRouter.WebSearchUserLocationServerTool? = nil,
            xSearch: OpenRouter.XSearchOptions? = nil
        ) {
            self.allowUncappedNative = allowUncappedNative
            self.allowedDomains = allowedDomains
            self.engine = engine
            self.excludeDomains = excludeDomains
            self.excludedDomains = excludedDomains
            self.includeDomains = includeDomains
            self.maxCharacters = maxCharacters
            self.maxResults = maxResults
            self.maxTotalResults = maxTotalResults
            self.maxUses = maxUses
            self.mode = mode
            self.searchContextSize = searchContextSize
            self.userLocation = userLocation
            self.xSearch = xSearch
        }
    }
}

extension OpenRouter.WebSearchServerToolConfig.Engine {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "native": .native
            case "exa": .exa
            case "parallel": .parallel
            case "firecrawl": .firecrawl
            case "perplexity": .perplexity
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .native: "native"
        case .exa: "exa"
        case .parallel: "parallel"
        case .firecrawl: "firecrawl"
        case .perplexity: "perplexity"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension OpenRouter.WebSearchServerToolConfig.Mode {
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

extension OpenRouter.WebSearchServerToolConfig.SearchContextSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension OpenRouter.WebSearchServerToolConfig {
    public enum Engine: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case native
        case exa
        case parallel
        case firecrawl
        case perplexity
        case auto
        case other(String)
    }
}

extension OpenRouter.WebSearchServerToolConfig {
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

extension OpenRouter.WebSearchServerToolConfig {
    public enum SearchContextSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}
