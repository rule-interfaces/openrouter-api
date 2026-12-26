public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Providers: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var providers: OpenRouter.Path.Providers { .init(contract: contract) }
}

extension OpenRouter.Path.Providers {
    public func list() async throws(OpenRouter.Failure) -> OpenRouterContracts3.Providers.Reply.List { try await self.contract.providers.list() }
}
