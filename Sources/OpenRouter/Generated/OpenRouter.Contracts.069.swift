public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Guardrails.Policies.Assignments {
    public struct ApiKey: Sendable {
        package let contract: OpenRouterContracts.API
        package let hash: String
    }
}

extension OpenRouter.Path.Guardrails.Policies.Assignments {
    public func apiKey(_ hash: String) -> OpenRouter.Path.Guardrails.Policies.Assignments.ApiKey { .init(contract: contract, hash: hash) }
}

extension OpenRouter.Path.Guardrails.Policies.Assignments.ApiKey {
    public func get(
        policyType: OpenRouterContracts2.Guardrails.Policies.Assignments.ApiKeys.Request.GetQuery.PolicyType,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.GuardrailPolicyAssignmentResponse {
        try await self.contract.guardrails.policies.assignments.apiKeys.get(
            hash: self.hash,
            OpenRouterContracts2.Guardrails.Policies.Assignments.ApiKeys.Request.GetQuery(policyType: policyType, workspaceId: workspaceId)
        )
    }

    public func replace(
        assigned: Bool,
        expectedAssignment: OpenRouterContracts2.Guardrails.Policies.Assignments.ApiKeys.Request.Replace.ExpectedAssignment,
        policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        policyType: OpenRouterContracts2.Guardrails.Policies.Assignments.ApiKeys.Request.Replace.PolicyType,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ChangeGuardrailPolicyAssignmentResponse {
        try await self.contract.guardrails.policies.assignments.apiKeys.replace(
            hash: self.hash,
            OpenRouterContracts2.Guardrails.Policies.Assignments.ApiKeys.Request.Replace(
                assigned: assigned,
                expectedAssignment: expectedAssignment,
                policyId: policyId,
                policyType: policyType,
                workspaceId: workspaceId
            )
        )
    }
}
