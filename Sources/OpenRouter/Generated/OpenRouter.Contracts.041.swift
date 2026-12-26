import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Credits.Purchases {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: String
    }
}

extension OpenRouter.Path.Credits.Purchases {
    public func callAsFunction(_ id: String) -> OpenRouter.Path.Credits.Purchases.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Credits.Purchases.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.CreditPurchaseResponse { try await self.contract.credits.purchases.get(id: self.id) }
}
