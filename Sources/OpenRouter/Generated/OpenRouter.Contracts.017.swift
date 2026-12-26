import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Audio.Speech.Models {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let author: String
        package let slug: String
    }
}

extension OpenRouter.Path.Audio.Speech.Models {
    public func callAsFunction(_ author: String, _ slug: String) -> OpenRouter.Path.Audio.Speech.Models.Item { .init(contract: contract, author: author, slug: slug) }
}

extension OpenRouter.Path.Audio.Speech.Models.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.SpeechModelResponse { try await self.contract.audio.speech.models.get(author: self.author, slug: self.slug) }
}
