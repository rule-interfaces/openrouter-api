import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Batches.Item {
    public struct Results: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: String
    }
}

extension OpenRouter.Path.Batches.Item {
    public var results: OpenRouter.Path.Batches.Item.Results { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Batches.Item.Results {
    public func list(limit: Int64? = nil, cursor: String? = nil) async throws(OpenRouter.Failure) -> OpenRouter.BatchResultsPageResponse {
        try await self.contract.batches.results.list(id: self.id, OpenRouterContracts1.Batches.Results.Request.ListQuery(limit: limit, cursor: cursor))
    }
}
