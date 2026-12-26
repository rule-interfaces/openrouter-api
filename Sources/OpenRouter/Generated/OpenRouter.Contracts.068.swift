import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Guardrails.Policies.Assignments {
    public struct ScimGroups: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Guardrails.Policies.Assignments {
    public var scimGroups: OpenRouter.Path.Guardrails.Policies.Assignments.ScimGroups { .init(contract: contract) }
}

extension OpenRouter.Path.Guardrails.Policies.Assignments.ScimGroups {
    public func list() async throws(OpenRouter.Failure) -> OpenRouter.ListScimGroupPolicyAssignmentsResponse { try await self.contract.guardrails.policies.assignments.scimGroups.list() }
}
