public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Api: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var api: OpenRouter.Path.Api { .init(contract: contract) }
}
