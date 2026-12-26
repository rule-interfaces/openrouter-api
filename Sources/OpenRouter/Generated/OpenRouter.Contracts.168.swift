import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path {
    public struct Video: Sendable {
        package let contract: OpenRouterContracts.API
        package let jobId: String
    }
}

extension OpenRouter.Path {
    public func video(_ jobId: String) -> OpenRouter.Path.Video { .init(contract: contract, jobId: jobId) }
}

extension OpenRouter.Path.Video {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.VideoGenerationResponse { try await self.contract.videos.get(jobId: self.jobId) }
}
