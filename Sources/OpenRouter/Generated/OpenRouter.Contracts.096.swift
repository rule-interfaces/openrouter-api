public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct ModelDetails: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var modelDetails: OpenRouter.Path.ModelDetails { .init(contract: contract) }
}
