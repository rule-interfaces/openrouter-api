public import OpenRouter_Types

extension OpenRouter.Path {
    public struct Auth: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var auth: OpenRouter.Path.Auth { .init(contract: contract) }
}
