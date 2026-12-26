public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Key: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var key: OpenRouter.Path.Key { .init(contract: contract) }
}

extension OpenRouter.Path.Key {
    public func get() async throws(OpenRouter.Failure) -> OpenRouterContracts2.Key.Reply.Get { try await self.contract.key.get() }
}
