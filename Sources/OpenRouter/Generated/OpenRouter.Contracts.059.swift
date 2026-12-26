public import OpenRouter_Types

extension OpenRouter.Path.Guardrails {
    public struct Assignments: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Guardrails {
    public var assignments: OpenRouter.Path.Guardrails.Assignments { .init(contract: contract) }
}
