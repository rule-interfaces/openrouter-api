public import OpenRouter_Types_1

extension OpenRouter.Path.Api {
    public struct Alpha: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Api {
    public var alpha: OpenRouter.Path.Api.Alpha { .init(contract: contract) }
}
