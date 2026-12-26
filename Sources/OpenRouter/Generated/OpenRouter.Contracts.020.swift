import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Audio.Transcriptions {
    public struct Models: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Audio.Transcriptions {
    public var models: OpenRouter.Path.Audio.Transcriptions.Models { .init(contract: contract) }
}

extension OpenRouter.Path.Audio.Transcriptions.Models {
    public func list() async throws(OpenRouter.Failure) -> OpenRouter.TranscriptionModelsListResponse { try await self.contract.audio.transcriptions.models.list() }
}
