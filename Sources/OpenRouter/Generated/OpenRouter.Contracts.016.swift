import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Audio.Speech {
    public struct Models: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Audio.Speech {
    public var models: OpenRouter.Path.Audio.Speech.Models { .init(contract: contract) }
}

extension OpenRouter.Path.Audio.Speech.Models {
    public func list() async throws(OpenRouter.Failure) -> OpenRouter.SpeechModelsListResponse { try await self.contract.audio.speech.models.list() }
}
