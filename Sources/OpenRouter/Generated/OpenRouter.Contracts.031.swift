public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Chat: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var chat: OpenRouter.Path.Chat { .init(contract: contract) }
}
