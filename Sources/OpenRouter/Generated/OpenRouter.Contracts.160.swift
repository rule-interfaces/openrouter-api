public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Container: Sendable {
        package let contract: OpenRouterContracts.API
        package let containerId: String
    }
}

extension OpenRouter.Path {
    public func container(_ containerId: String) -> OpenRouter.Path.Container { .init(contract: contract, containerId: containerId) }
}
