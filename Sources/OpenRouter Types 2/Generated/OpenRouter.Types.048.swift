public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnifiedBenchmarksMeta: Hashable, Sendable, JSON.Coded {
        public var asOf: String
        public var modelCount: Int64
        public let version: OpenRouter.UnifiedBenchmarksMeta.Version
        public var citation: String?
        public var source: OpenRouter.UnifiedBenchmarksMeta.Source?
        public var sourceUrl: String?
        public var taskType: String?

        public init(asOf: String, modelCount: Int64, citation: String? = nil, source: OpenRouter.UnifiedBenchmarksMeta.Source? = nil, sourceUrl: String? = nil, taskType: String? = nil) {
            self.asOf = asOf
            self.modelCount = modelCount
            self.citation = citation
            self.source = source
            self.sourceUrl = sourceUrl
            self.taskType = taskType
            self.version = .v1
        }

        private init(
            asOf: String,
            modelCount: Int64,
            version: OpenRouter.UnifiedBenchmarksMeta.Version,
            citation: String?,
            source: OpenRouter.UnifiedBenchmarksMeta.Source?,
            sourceUrl: String?,
            taskType: String?
        ) {
            self.asOf = asOf
            self.modelCount = modelCount
            self.version = version
            self.citation = citation
            self.source = source
            self.sourceUrl = sourceUrl
            self.taskType = taskType
        }
    }
}

extension OpenRouter.UnifiedBenchmarksMeta.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "artificial-analysis": .artificialAnalysis
            case "design-arena": .designArena
            case "openrouter": .openrouter
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .artificialAnalysis: "artificial-analysis"
        case .designArena: "design-arena"
        case .openrouter: "openrouter"
        case .other(let value): value
        }
    }
}

extension OpenRouter.UnifiedBenchmarksMeta.Version {
    public var description: String { rawValue }
}

extension OpenRouter.UnifiedBenchmarksMeta {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case artificialAnalysis
        case designArena
        case openrouter
        case other(String)
    }
}

extension OpenRouter.UnifiedBenchmarksMeta {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v1
    }
}
