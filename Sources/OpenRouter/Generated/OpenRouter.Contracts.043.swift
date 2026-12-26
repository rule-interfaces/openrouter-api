public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Datasets {
    public struct AppRankings: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Datasets {
    public var appRankings: OpenRouter.Path.Datasets.AppRankings { .init(contract: contract) }
}

extension OpenRouter.Path.Datasets.AppRankings {
    public func get(
        category: OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.Category? = nil,
        subcategory: OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.Subcategory? = nil,
        sort: OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery.Sort? = nil,
        startDate: String? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.AppRankingsResponse {
        try await self.contract.datasets.appRankings.get(
            OpenRouterContracts1.Datasets.AppRankings.Request.GetQuery(category: category, subcategory: subcategory, sort: sort, startDate: startDate, endDate: endDate, limit: limit, offset: offset)
        )
    }
}
