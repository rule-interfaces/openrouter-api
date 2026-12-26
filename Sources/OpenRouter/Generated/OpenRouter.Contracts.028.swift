public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path {
    public struct Benchmarks: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var benchmarks: OpenRouter.Path.Benchmarks { .init(contract: contract) }
}

extension OpenRouter.Path.Benchmarks {
    public func get(
        source: OpenRouterContracts1.Benchmarks.Request.GetQuery.Source? = nil,
        taskType: OpenRouterContracts1.Benchmarks.Request.GetQuery.TaskType? = nil,
        benchmarkType: OpenRouterContracts1.Benchmarks.Request.GetQuery.BenchmarkType? = nil,
        includeRunConfig: Bool? = nil,
        searchEngine: String? = nil,
        searchSurface: OpenRouterContracts1.Benchmarks.Request.GetQuery.SearchSurface? = nil,
        arena: OpenRouterContracts1.Benchmarks.Request.GetQuery.Arena? = nil,
        category: String? = nil,
        maxResults: Int64? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.UnifiedBenchmarksResponse {
        try await self.contract.benchmarks.get(
            OpenRouterContracts1.Benchmarks.Request.GetQuery(
                source: source,
                taskType: taskType,
                benchmarkType: benchmarkType,
                includeRunConfig: includeRunConfig,
                searchEngine: searchEngine,
                searchSurface: searchSurface,
                arena: arena,
                category: category,
                maxResults: maxResults
            )
        )
    }
}
