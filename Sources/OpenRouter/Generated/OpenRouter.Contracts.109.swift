public import OpenRouter_Types

extension OpenRouter.Path {
    public struct Organization: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var organization: OpenRouter.Path.Organization { .init(contract: contract) }
}
