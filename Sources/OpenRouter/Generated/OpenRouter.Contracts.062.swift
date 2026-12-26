public import OpenRouter_Types_1

extension OpenRouter.Path.Guardrails {
    public struct Policies: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Guardrails {
    public var policies: OpenRouter.Path.Guardrails.Policies { .init(contract: contract) }
}
