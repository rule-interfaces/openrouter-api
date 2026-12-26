import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Embeddings {
    public struct Models: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Embeddings {
    public var models: OpenRouter.Path.Embeddings.Models { .init(contract: contract) }
}

extension OpenRouter.Path.Embeddings.Models {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(OpenRouter.Failure) -> OpenRouter.EmbeddingsModelsListResponse {
        try await self.contract.embeddings.models.list(OpenRouterContracts1.Embeddings.Models.Request.ListQuery(offset: offset, limit: limit))
    }
}
