public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path {
    public struct Videos: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var videos: OpenRouter.Path.Videos { .init(contract: contract) }
}

extension OpenRouter.Path.Videos {
    public func create(
        _ headers: OpenRouterContracts3.Videos.Request.CreateHeaders,
        _ request: OpenRouterContracts3.Videos.Request.Create
    ) async throws(OpenRouter.Failure) -> OpenRouter.VideoGenerationResponse {
        try await self.contract.videos.create(headers, request)
    }
}
