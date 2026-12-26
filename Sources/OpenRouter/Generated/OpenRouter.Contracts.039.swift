import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Credits.Purchases {
    public struct Setup: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Credits.Purchases {
    public var setup: OpenRouter.Path.Credits.Purchases.Setup { .init(contract: contract) }
}

extension OpenRouter.Path.Credits.Purchases.Setup {
    public func get() async throws(OpenRouter.Failure) -> String { try await self.contract.credits.purchases.setup.get() }
}
