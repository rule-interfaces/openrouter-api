public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Vault: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var vault: OpenRouter.Path.Vault { .init(contract: contract) }
}
