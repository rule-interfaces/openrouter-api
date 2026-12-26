public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Containers: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var containers: OpenRouter.Path.Containers { .init(contract: contract) }
}
