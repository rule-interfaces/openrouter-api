public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Benchmarks: Benchmarks.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenRouterContracts1.Benchmarks.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouter.UnifiedBenchmarksResponse
        }
    }
}

extension OpenRouterContracts1.Benchmarks: HTTP.Interface {}

extension OpenRouterContracts1.Benchmarks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/benchmarks"
        HTTP.Query.form(OpenRouterContracts1.Benchmarks.Request.GetQuery.self)
    }
}

extension OpenRouterContracts1.Benchmarks {
    public enum Request {}
}

extension OpenRouterContracts1.Benchmarks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var source: OpenRouterContracts1.Benchmarks.Request.GetQuery.Source?
        public var taskType: OpenRouterContracts1.Benchmarks.Request.GetQuery.TaskType?
        public var benchmarkType: OpenRouterContracts1.Benchmarks.Request.GetQuery.BenchmarkType?
        public var includeRunConfig: Bool?
        public var searchEngine: String?
        public var searchSurface: OpenRouterContracts1.Benchmarks.Request.GetQuery.SearchSurface?
        public var arena: OpenRouterContracts1.Benchmarks.Request.GetQuery.Arena?
        public var category: String?
        public var maxResults: Int64?

        public init(
            source: OpenRouterContracts1.Benchmarks.Request.GetQuery.Source? = nil,
            taskType: OpenRouterContracts1.Benchmarks.Request.GetQuery.TaskType? = nil,
            benchmarkType: OpenRouterContracts1.Benchmarks.Request.GetQuery.BenchmarkType? = nil,
            includeRunConfig: Bool? = nil,
            searchEngine: String? = nil,
            searchSurface: OpenRouterContracts1.Benchmarks.Request.GetQuery.SearchSurface? = nil,
            arena: OpenRouterContracts1.Benchmarks.Request.GetQuery.Arena? = nil,
            category: String? = nil,
            maxResults: Int64? = nil
        ) {
            self.source = source
            self.taskType = taskType
            self.benchmarkType = benchmarkType
            self.includeRunConfig = includeRunConfig
            self.searchEngine = searchEngine
            self.searchSurface = searchSurface
            self.arena = arena
            self.category = category
            self.maxResults = maxResults
        }
    }
}

extension OpenRouterContracts1.Benchmarks.Request.GetQuery.Source {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Benchmarks.Request.GetQuery.TaskType {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Benchmarks.Request.GetQuery.BenchmarkType {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Benchmarks.Request.GetQuery.SearchSurface {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Benchmarks.Request.GetQuery.Arena {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Benchmarks.Request.GetQuery {
    public enum Source: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case artificialAnalysis = "artificial-analysis"
        case designArena = "design-arena"
        case openrouter
    }
}

extension OpenRouterContracts1.Benchmarks.Request.GetQuery {
    public enum TaskType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case intelligence
        case coding
        case agentic
        case financeAndAccounting = "finance-and-accounting"
        case strategyAndOps = "strategy-and-ops"
        case legal
        case healthcareAndMedical = "healthcare-and-medical"
        case engineering
        case economics
        case cyber
        case multilingual
        case decision
        case codingAgent = "coding-agent"
        case search
    }
}

extension OpenRouterContracts1.Benchmarks.Request.GetQuery {
    public enum BenchmarkType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case gpqaDiamond = "gpqa_diamond"
        case tauBenchVerifiedAirline = "tau_bench_verified_airline"
        case searchBrowsecomp = "search_browsecomp"
        case searchHle = "search_hle"
        case searchDsqa = "search_dsqa"
        case searchWidesearch = "search_widesearch"
    }
}

extension OpenRouterContracts1.Benchmarks.Request.GetQuery {
    public enum SearchSurface: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case serverTool = "server-tool"
        case plugin
    }
}

extension OpenRouterContracts1.Benchmarks.Request.GetQuery {
    public enum Arena: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case models
        case builders
        case agents
    }
}
