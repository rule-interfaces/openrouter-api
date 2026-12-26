import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Rerank {
    public struct Models: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Rerank {
    public var models: OpenRouter.Path.Rerank.Models { .init(contract: contract) }
}

extension OpenRouter.Path.Rerank.Models {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(OpenRouter.Failure) -> OpenRouter.RerankModelsListResponse {
        try await self.contract.rerank.models.list(OpenRouterContracts3.Rerank.Models.Request.ListQuery(offset: offset, limit: limit))
    }
}
