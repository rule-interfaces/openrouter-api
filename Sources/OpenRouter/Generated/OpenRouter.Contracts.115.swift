public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path.Presets.Item.Chat {
    public struct Completions: Sendable {
        package let contract: OpenRouterContracts.API
        package let slug: String
    }
}

extension OpenRouter.Path.Presets.Item.Chat {
    public var completions: OpenRouter.Path.Presets.Item.Chat.Completions { .init(contract: contract, slug: slug) }
}

extension OpenRouter.Path.Presets.Item.Chat.Completions {
    public func create(
        _ query: OpenRouterContracts2.Presets.Chat.Completions.Request.CreateQuery,
        _ request: OpenRouterContracts2.Presets.Chat.Completions.Request.Create
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreatePresetFromInferenceResponse {
        try await self.contract.presets.chat.completions.create(slug: self.slug, query, request)
    }
}
