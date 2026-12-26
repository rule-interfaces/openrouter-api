public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Audio: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var audio: OpenRouter.Path.Audio { .init(contract: contract) }
}
