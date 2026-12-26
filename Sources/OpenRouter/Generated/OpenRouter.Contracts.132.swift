public import OpenRouter_Types

extension OpenRouter.Path {
    public struct Scim: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var scim: OpenRouter.Path.Scim { .init(contract: contract) }
}
