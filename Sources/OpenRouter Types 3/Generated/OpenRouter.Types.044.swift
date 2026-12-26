public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Preview20250311WebSearchServerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.Preview20250311WebSearchServerTool.TypeValue
        public var allowUncappedNative: Bool?
        public var engine: OpenRouter.Preview20250311WebSearchServerTool.Engine?
        public var filters: OpenRouter.WebSearchDomainFilter?
        public var maxResults: Int64?
        public var maxUses: Int64?
        public var mode: OpenRouter.Preview20250311WebSearchServerTool.Mode?
        public var searchContextSize: OpenRouter.Preview20250311WebSearchServerTool.SearchContextSize?
        public var userLocation: OpenRouter.PreviewWebSearchUserLocation?
        public var xSearch: OpenRouter.XSearchOptions?

        public init(
            allowUncappedNative: Bool? = nil,
            engine: OpenRouter.Preview20250311WebSearchServerTool.Engine? = nil,
            filters: OpenRouter.WebSearchDomainFilter? = nil,
            maxResults: Int64? = nil,
            maxUses: Int64? = nil,
            mode: OpenRouter.Preview20250311WebSearchServerTool.Mode? = nil,
            searchContextSize: OpenRouter.Preview20250311WebSearchServerTool.SearchContextSize? = nil,
            userLocation: OpenRouter.PreviewWebSearchUserLocation? = nil,
            xSearch: OpenRouter.XSearchOptions? = nil
        ) {
            self.allowUncappedNative = allowUncappedNative
            self.engine = engine
            self.filters = filters
            self.maxResults = maxResults
            self.maxUses = maxUses
            self.mode = mode
            self.searchContextSize = searchContextSize
            self.userLocation = userLocation
            self.xSearch = xSearch
            self.type = .webSearchPreview20250311
        }

        private init(
            type: OpenRouter.Preview20250311WebSearchServerTool.TypeValue,
            allowUncappedNative: Bool?,
            engine: OpenRouter.Preview20250311WebSearchServerTool.Engine?,
            filters: OpenRouter.WebSearchDomainFilter?,
            maxResults: Int64?,
            maxUses: Int64?,
            mode: OpenRouter.Preview20250311WebSearchServerTool.Mode?,
            searchContextSize: OpenRouter.Preview20250311WebSearchServerTool.SearchContextSize?,
            userLocation: OpenRouter.PreviewWebSearchUserLocation?,
            xSearch: OpenRouter.XSearchOptions?
        ) {
            self.type = type
            self.allowUncappedNative = allowUncappedNative
            self.engine = engine
            self.filters = filters
            self.maxResults = maxResults
            self.maxUses = maxUses
            self.mode = mode
            self.searchContextSize = searchContextSize
            self.userLocation = userLocation
            self.xSearch = xSearch
        }
    }
}

extension OpenRouter.Preview20250311WebSearchServerTool.Engine {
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

extension OpenRouter.Preview20250311WebSearchServerTool.Mode {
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

extension OpenRouter.Preview20250311WebSearchServerTool.SearchContextSize {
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

extension OpenRouter.Preview20250311WebSearchServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.Preview20250311WebSearchServerTool {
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

extension OpenRouter.Preview20250311WebSearchServerTool {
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

extension OpenRouter.Preview20250311WebSearchServerTool {
    public enum SearchContextSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension OpenRouter.Preview20250311WebSearchServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchPreview20250311 = "web_search_preview_2025_03_11"
    }
}
