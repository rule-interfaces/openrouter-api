import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path {
    public struct Generation: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var generation: OpenRouter.Path.Generation { .init(contract: contract) }
}

extension OpenRouter.Path.Generation {
    public func get(id: String) async throws(OpenRouter.Failure) -> OpenRouter.GenerationResponse { try await self.contract.generation.get(OpenRouterContracts2.Generation.Request.GetQuery(id: id)) }
}
