public import OpenRouter_Types_1

extension OpenRouter.Path.Guardrails.Policies.Assignments {
    public struct ApiKeys: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Guardrails.Policies.Assignments {
    public var apiKeys: OpenRouter.Path.Guardrails.Policies.Assignments.ApiKeys { .init(contract: contract) }
}
