import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter.Path.Models {
    public struct Count: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Models {
    public var count: OpenRouter.Path.Models.Count { .init(contract: contract) }
}

extension OpenRouter.Path.Models.Count {
    public func get(outputModalities: String? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ModelsCountResponse {
        try await self.contract.models.count.get(OpenRouterContracts2.Models.Count.Request.GetQuery(outputModalities: outputModalities))
    }
}
