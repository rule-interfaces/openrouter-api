public import OpenRouter_Types_1

extension OpenRouter.Path.Presets.Item {
    public struct Chat: Sendable {
        package let contract: OpenRouterContracts.API
        package let slug: String
    }
}

extension OpenRouter.Path.Presets.Item {
    public var chat: OpenRouter.Path.Presets.Item.Chat { .init(contract: contract, slug: slug) }
}
