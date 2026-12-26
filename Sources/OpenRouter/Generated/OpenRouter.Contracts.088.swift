public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Images {
    public struct Jobs: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Images {
    public var jobs: OpenRouter.Path.Images.Jobs { .init(contract: contract) }
}

extension OpenRouter.Path.Images.Jobs {
    public func create(
        _ headers: OpenRouterContracts2.Images.Jobs.Request.CreateHeaders,
        _ request: OpenRouterContracts2.Images.Jobs.Request.Create
    ) async throws(OpenRouter.Failure) -> OpenRouter.ImageGenerationJobResponse {
        try await self.contract.images.jobs.create(headers, request)
    }
}
