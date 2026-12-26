public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Routing: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var routing: OpenRouter.Path.Routing { .init(contract: contract) }
}
