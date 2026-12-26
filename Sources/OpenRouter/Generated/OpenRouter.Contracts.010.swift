public import OpenRouter_Types

extension OpenRouter.Path.Api {
    public struct Alpha: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Api {
    public var alpha: OpenRouter.Path.Api.Alpha { .init(contract: contract) }
}
