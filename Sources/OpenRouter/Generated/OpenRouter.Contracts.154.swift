import OpenRouter_Contracts_3
public import OpenRouter_Types

extension OpenRouter.Path.Videos {
    public struct Models: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Videos {
    public var models: OpenRouter.Path.Videos.Models { .init(contract: contract) }
}

extension OpenRouter.Path.Videos.Models {
    public func list() async throws(OpenRouter.Failure) -> OpenRouter.VideoModelsListResponse { try await self.contract.videos.models.list() }
}
