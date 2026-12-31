public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnifiedBenchmarksSearchItem: Hashable, Sendable, JSON.Coded {
        public var benchmarkType: OpenRouter.UnifiedBenchmarksSearchItem.BenchmarkType
        public var displayName: String
        public var lastRunTimestamp: String
        public var modelPermaslug: String
        public var primaryMetric: OpenRouter.UnifiedBenchmarksSearchItem.PrimaryMetric
        public var primaryScore: Double
        public var searchEngine: String
        public var searchSurface: OpenRouter.UnifiedBenchmarksSearchItem.SearchSurface
        public let source: OpenRouter.UnifiedBenchmarksSearchItem.Source
        public var totalTasks: Int64
        public var avgCostPerTask: Double?
        public var avgLatencyPerTaskMs: Double?
        public var runConfig: OpenRouter.UnifiedBenchmarksSearchRunConfig?

        public init(
            benchmarkType: OpenRouter.UnifiedBenchmarksSearchItem.BenchmarkType,
            displayName: String,
            lastRunTimestamp: String,
            modelPermaslug: String,
            primaryMetric: OpenRouter.UnifiedBenchmarksSearchItem.PrimaryMetric,
            primaryScore: Double,
            searchEngine: String,
            searchSurface: OpenRouter.UnifiedBenchmarksSearchItem.SearchSurface,
            totalTasks: Int64,
            avgCostPerTask: Double? = nil,
            avgLatencyPerTaskMs: Double? = nil,
            runConfig: OpenRouter.UnifiedBenchmarksSearchRunConfig? = nil
        ) {
            self.benchmarkType = benchmarkType
            self.displayName = displayName
            self.lastRunTimestamp = lastRunTimestamp
            self.modelPermaslug = modelPermaslug
            self.primaryMetric = primaryMetric
            self.primaryScore = primaryScore
            self.searchEngine = searchEngine
            self.searchSurface = searchSurface
            self.totalTasks = totalTasks
            self.avgCostPerTask = avgCostPerTask
            self.avgLatencyPerTaskMs = avgLatencyPerTaskMs
            self.runConfig = runConfig
            self.source = .openrouter
        }

        private init(
            benchmarkType: OpenRouter.UnifiedBenchmarksSearchItem.BenchmarkType,
            displayName: String,
            lastRunTimestamp: String,
            modelPermaslug: String,
            primaryMetric: OpenRouter.UnifiedBenchmarksSearchItem.PrimaryMetric,
            primaryScore: Double,
            searchEngine: String,
            searchSurface: OpenRouter.UnifiedBenchmarksSearchItem.SearchSurface,
            source: OpenRouter.UnifiedBenchmarksSearchItem.Source,
            totalTasks: Int64,
            avgCostPerTask: Double?,
            avgLatencyPerTaskMs: Double?,
            runConfig: OpenRouter.UnifiedBenchmarksSearchRunConfig?
        ) {
            self.benchmarkType = benchmarkType
            self.displayName = displayName
            self.lastRunTimestamp = lastRunTimestamp
            self.modelPermaslug = modelPermaslug
            self.primaryMetric = primaryMetric
            self.primaryScore = primaryScore
            self.searchEngine = searchEngine
            self.searchSurface = searchSurface
            self.source = source
            self.totalTasks = totalTasks
            self.avgCostPerTask = avgCostPerTask
            self.avgLatencyPerTaskMs = avgLatencyPerTaskMs
            self.runConfig = runConfig
        }
    }
}

extension OpenRouter.UnifiedBenchmarksSearchItem.BenchmarkType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "search_browsecomp": .searchBrowsecomp
            case "search_hle": .searchHle
            case "search_dsqa": .searchDsqa
            case "search_widesearch": .searchWidesearch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .searchBrowsecomp: "search_browsecomp"
        case .searchHle: "search_hle"
        case .searchDsqa: "search_dsqa"
        case .searchWidesearch: "search_widesearch"
        case .other(let value): value
        }
    }
}

extension OpenRouter.UnifiedBenchmarksSearchItem.PrimaryMetric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "accuracy": .accuracy
            case "f1_by_item": .f1ByItem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accuracy: "accuracy"
        case .f1ByItem: "f1_by_item"
        case .other(let value): value
        }
    }
}

extension OpenRouter.UnifiedBenchmarksSearchItem.SearchSurface {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server-tool": .serverTool
            case "plugin": .plugin
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serverTool: "server-tool"
        case .plugin: "plugin"
        case .other(let value): value
        }
    }
}

extension OpenRouter.UnifiedBenchmarksSearchItem.Source {
    public var description: String { rawValue }
}

extension OpenRouter.UnifiedBenchmarksSearchItem {
    public enum BenchmarkType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case searchBrowsecomp
        case searchHle
        case searchDsqa
        case searchWidesearch
        case other(String)
    }
}

extension OpenRouter.UnifiedBenchmarksSearchItem {
    public enum PrimaryMetric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accuracy
        case f1ByItem
        case other(String)
    }
}

extension OpenRouter.UnifiedBenchmarksSearchItem {
    public enum SearchSurface: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serverTool
        case plugin
        case other(String)
    }
}

extension OpenRouter.UnifiedBenchmarksSearchItem {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouter
    }
}
