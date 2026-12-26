import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Audio.Speech {
    public struct Job: Sendable {
        package let contract: OpenRouterContracts.API
        package let jobId: String
    }
}

extension OpenRouter.Path.Audio.Speech {
    public func job(_ jobId: String) -> OpenRouter.Path.Audio.Speech.Job { .init(contract: contract, jobId: jobId) }
}

extension OpenRouter.Path.Audio.Speech.Job {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.SpeechGenerationJobResponse { try await self.contract.audio.speech.jobs.get(jobId: self.jobId) }
}
