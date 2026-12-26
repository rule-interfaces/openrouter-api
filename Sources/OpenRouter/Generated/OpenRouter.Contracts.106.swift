public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Observability: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var observability: OpenRouter.Path.Observability { .init(contract: contract) }
}
