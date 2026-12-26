public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Organization: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var organization: OpenRouter.Path.Organization { .init(contract: contract) }
}
