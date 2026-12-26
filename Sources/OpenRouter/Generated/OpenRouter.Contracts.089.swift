import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Images {
    public struct Models: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Images {
    public var models: OpenRouter.Path.Images.Models { .init(contract: contract) }
}

extension OpenRouter.Path.Images.Models {
    public func list() async throws(OpenRouter.Failure) -> OpenRouter.ImageModelsListResponse { try await self.contract.images.models.list() }
}
