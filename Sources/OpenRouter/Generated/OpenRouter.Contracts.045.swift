public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Datasets {
    public struct SessionCost: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Datasets {
    public var sessionCost: OpenRouter.Path.Datasets.SessionCost { .init(contract: contract) }
}

extension OpenRouter.Path.Datasets.SessionCost {
    public func get(
        appSlug: String? = nil,
        model: String? = nil,
        turnRange: OpenRouterContracts1.Datasets.SessionCost.Request.GetQuery.TurnRange? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.SessionCostResponse {
        try await self.contract.datasets.sessionCost.get(OpenRouterContracts1.Datasets.SessionCost.Request.GetQuery(appSlug: appSlug, model: model, turnRange: turnRange, limit: limit, offset: offset))
    }
}
