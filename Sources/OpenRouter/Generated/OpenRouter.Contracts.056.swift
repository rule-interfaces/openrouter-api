import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Generation {
    public struct Content: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Generation {
    public var content: OpenRouter.Path.Generation.Content { .init(contract: contract) }
}

extension OpenRouter.Path.Generation.Content {
    public func get(id: String) async throws(OpenRouter.Failure) -> OpenRouter.GenerationContentResponse {
        try await self.contract.generation.content.get(OpenRouterContracts2.Generation.Content.Request.GetQuery(id: id))
    }
}
