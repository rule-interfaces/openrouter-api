public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnifiedBenchmarksORItem: Hashable, Sendable, JSON.Coded {
        public var accuracy: Double
        public var benchmarkType: OpenRouter.UnifiedBenchmarksORItem.BenchmarkType
        public var displayName: String
        public var lastRunTimestamp: String
        public var modelPermaslug: String
        public let source: OpenRouter.UnifiedBenchmarksORItem.Source
        public var totalTasks: Int64
        public var accuracyStddev: Double?
        public var avgCostPerTask: Double?

        public init(
            accuracy: Double,
            benchmarkType: OpenRouter.UnifiedBenchmarksORItem.BenchmarkType,
            displayName: String,
            lastRunTimestamp: String,
            modelPermaslug: String,
            totalTasks: Int64,
            accuracyStddev: Double? = nil,
            avgCostPerTask: Double? = nil
        ) {
            self.accuracy = accuracy
            self.benchmarkType = benchmarkType
            self.displayName = displayName
            self.lastRunTimestamp = lastRunTimestamp
            self.modelPermaslug = modelPermaslug
            self.totalTasks = totalTasks
            self.accuracyStddev = accuracyStddev
            self.avgCostPerTask = avgCostPerTask
            self.source = .openrouter
        }

        private init(
            accuracy: Double,
            benchmarkType: OpenRouter.UnifiedBenchmarksORItem.BenchmarkType,
            displayName: String,
            lastRunTimestamp: String,
            modelPermaslug: String,
            source: OpenRouter.UnifiedBenchmarksORItem.Source,
            totalTasks: Int64,
            accuracyStddev: Double?,
            avgCostPerTask: Double?
        ) {
            self.accuracy = accuracy
            self.benchmarkType = benchmarkType
            self.displayName = displayName
            self.lastRunTimestamp = lastRunTimestamp
            self.modelPermaslug = modelPermaslug
            self.source = source
            self.totalTasks = totalTasks
            self.accuracyStddev = accuracyStddev
            self.avgCostPerTask = avgCostPerTask
        }
    }
}

extension OpenRouter.UnifiedBenchmarksORItem.BenchmarkType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gpqa_diamond": .gpqaDiamond
            case "tau_bench_verified_airline": .tauBenchVerifiedAirline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gpqaDiamond: "gpqa_diamond"
        case .tauBenchVerifiedAirline: "tau_bench_verified_airline"
        case .other(let value): value
        }
    }
}

extension OpenRouter.UnifiedBenchmarksORItem.Source {
    public var description: String { rawValue }
}

extension OpenRouter.UnifiedBenchmarksORItem {
    public enum BenchmarkType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gpqaDiamond
        case tauBenchVerifiedAirline
        case other(String)
    }
}

extension OpenRouter.UnifiedBenchmarksORItem {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouter
    }
}
