public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Classifications: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var classifications: OpenRouter.Path.Classifications { .init(contract: contract) }
}
