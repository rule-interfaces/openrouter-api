public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Datasets {
    public struct RankingsDaily: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Datasets {
    public var rankingsDaily: OpenRouter.Path.Datasets.RankingsDaily { .init(contract: contract) }
}

extension OpenRouter.Path.Datasets.RankingsDaily {
    public func get(
        startDate: String? = nil,
        endDate: String? = nil,
        period: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.Period? = nil,
        modality: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.Modality? = nil,
        contextBucket: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.ContextBucket? = nil,
        category: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.Category? = nil,
        languageType: OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery.LanguageType? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.RankingsDailyResponse {
        try await self.contract.datasets.rankingsDaily.get(
            OpenRouterContracts1.Datasets.RankingsDaily.Request.GetQuery(
                startDate: startDate,
                endDate: endDate,
                period: period,
                modality: modality,
                contextBucket: contextBucket,
                category: category,
                languageType: languageType
            )
        )
    }
}
