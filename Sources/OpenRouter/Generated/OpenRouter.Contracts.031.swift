public import OpenRouter_Types

extension OpenRouter.Path {
    public struct Chat: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var chat: OpenRouter.Path.Chat { .init(contract: contract) }
}
