public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Datasets: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var datasets: OpenRouter.Path.Datasets { .init(contract: contract) }
}
