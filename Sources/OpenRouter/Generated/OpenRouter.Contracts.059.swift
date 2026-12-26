public import OpenRouter_Types_1

extension OpenRouter.Path.Guardrails {
    public struct Assignments: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Guardrails {
    public var assignments: OpenRouter.Path.Guardrails.Assignments { .init(contract: contract) }
}
