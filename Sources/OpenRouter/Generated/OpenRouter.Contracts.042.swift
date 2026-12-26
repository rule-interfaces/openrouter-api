public import OpenRouter_Types

extension OpenRouter.Path {
    public struct Datasets: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var datasets: OpenRouter.Path.Datasets { .init(contract: contract) }
}
