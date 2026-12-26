public import OpenRouter_Types_1

extension OpenRouter.Path.Guardrails.Policies.Assignments {
    public struct Members: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Guardrails.Policies.Assignments {
    public var members: OpenRouter.Path.Guardrails.Policies.Assignments.Members { .init(contract: contract) }
}
