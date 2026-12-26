public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Endpoints: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var endpoints: OpenRouter.Path.Endpoints { .init(contract: contract) }
}
