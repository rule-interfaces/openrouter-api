import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Routing {
    public struct ProviderConfigs: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Routing {
    public var providerConfigs: OpenRouter.Path.Routing.ProviderConfigs { .init(contract: contract) }
}

extension OpenRouter.Path.Routing.ProviderConfigs {
    public func list() async throws(OpenRouter.Failure) -> OpenRouter.ListProviderRoutingConfigsResponse { try await self.contract.routing.providerConfigs.list() }
}
