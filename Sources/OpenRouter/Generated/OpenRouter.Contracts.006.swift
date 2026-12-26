public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Analytics {
    public struct Query: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Analytics {
    public var query: OpenRouter.Path.Analytics.Query { .init(contract: contract) }
}

extension OpenRouter.Path.Analytics.Query {
    public func create(
        metrics: [String],
        apiKeyTagKey: String? = nil,
        classifierDimensions: OpenRouterContracts1.Analytics.Query.Request.Create.ClassifierDimensions? = nil,
        classifierFilters: OpenRouterContracts1.Analytics.Query.Request.Create.ClassifierFilters? = nil,
        dimensions: [String]? = nil,
        filters: [OpenRouter.Filter]? = nil,
        granularity: String? = nil,
        groupLimit: Int64? = nil,
        limit: Int64? = nil,
        orderBy: OpenRouterContracts1.Analytics.Query.Request.Create.OrderBy? = nil,
        timeRange: OpenRouterContracts1.Analytics.Query.Request.Create.TimeRange? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouterContracts1.Analytics.Query.Reply.Create {
        try await self.contract.analytics.query.create(
            OpenRouterContracts1.Analytics.Query.Request.Create(
                metrics: metrics,
                apiKeyTagKey: apiKeyTagKey,
                classifierDimensions: classifierDimensions,
                classifierFilters: classifierFilters,
                dimensions: dimensions,
                filters: filters,
                granularity: granularity,
                groupLimit: groupLimit,
                limit: limit,
                orderBy: orderBy,
                timeRange: timeRange
            )
        )
    }
}
