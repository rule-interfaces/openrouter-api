public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Scim: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var scim: OpenRouter.Path.Scim { .init(contract: contract) }
}
