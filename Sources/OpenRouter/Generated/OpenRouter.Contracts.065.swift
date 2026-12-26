public import OpenRouter_Types_1

extension OpenRouter.Path.Guardrails.Policies {
    public struct Assignments: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Guardrails.Policies {
    public var assignments: OpenRouter.Path.Guardrails.Policies.Assignments { .init(contract: contract) }
}
