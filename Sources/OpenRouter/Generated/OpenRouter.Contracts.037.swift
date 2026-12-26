import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Credits {
    public struct Coinbase: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Credits {
    public var coinbase: OpenRouter.Path.Credits.Coinbase { .init(contract: contract) }
}

extension OpenRouter.Path.Credits.Coinbase {
    public func create() async throws(OpenRouter.Failure) { try await self.contract.credits.coinbase.create() }
}
