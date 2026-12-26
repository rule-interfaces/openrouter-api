public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Oauth: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var oauth: OpenRouter.Path.Oauth { .init(contract: contract) }
}
