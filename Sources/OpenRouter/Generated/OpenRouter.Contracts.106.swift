public import OpenRouter_Types

extension OpenRouter.Path {
    public struct Observability: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var observability: OpenRouter.Path.Observability { .init(contract: contract) }
}
