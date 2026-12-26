public import OpenRouter_Types

extension OpenRouter.Path {
    public struct Analytics: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var analytics: OpenRouter.Path.Analytics { .init(contract: contract) }
}
