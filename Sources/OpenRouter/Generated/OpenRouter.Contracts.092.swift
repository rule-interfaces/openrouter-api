import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Images {
    public struct Job: Sendable {
        package let contract: OpenRouterContracts.API
        package let jobId: String
    }
}

extension OpenRouter.Path.Images {
    public func job(_ jobId: String) -> OpenRouter.Path.Images.Job { .init(contract: contract, jobId: jobId) }
}

extension OpenRouter.Path.Images.Job {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.ImageGenerationJobResponse { try await self.contract.images.jobs.get(jobId: self.jobId) }
}
