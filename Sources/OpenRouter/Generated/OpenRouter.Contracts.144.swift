public import OpenRouter_Types_1

extension OpenRouter.Path.Vault {
    public struct Interns: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Vault {
    public var interns: OpenRouter.Path.Vault.Interns { .init(contract: contract) }
}
