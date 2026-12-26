public import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Audio.Speech {
    public struct Jobs: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Audio.Speech {
    public var jobs: OpenRouter.Path.Audio.Speech.Jobs { .init(contract: contract) }
}

extension OpenRouter.Path.Audio.Speech.Jobs {
    public func create(
        _ headers: OpenRouterContracts1.Audio.Speech.Jobs.Request.CreateHeaders,
        _ request: OpenRouterContracts1.Audio.Speech.Jobs.Request.Create
    ) async throws(OpenRouter.Failure) -> OpenRouter.SpeechGenerationJobResponse {
        try await self.contract.audio.speech.jobs.create(headers, request)
    }
}
