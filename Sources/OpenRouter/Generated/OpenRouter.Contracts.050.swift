public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Endpoints {
    public struct Zdr: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Endpoints {
    public var zdr: OpenRouter.Path.Endpoints.Zdr { .init(contract: contract) }
}

extension OpenRouter.Path.Endpoints.Zdr {
    public func list() async throws(OpenRouter.Failure) -> OpenRouterContracts2.Endpoints.Zdr.Reply.List { try await self.contract.endpoints.zdr.list() }
}
