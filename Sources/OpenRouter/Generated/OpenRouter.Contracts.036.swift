public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Credits: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var credits: OpenRouter.Path.Credits { .init(contract: contract) }
}

extension OpenRouter.Path.Credits {
    public func get() async throws(OpenRouter.Failure) -> OpenRouterContracts1.Credits.Reply.Get { try await self.contract.credits.get() }
}
