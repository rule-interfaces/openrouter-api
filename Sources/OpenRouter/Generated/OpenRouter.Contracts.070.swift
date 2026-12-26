public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Guardrails.Policies.Assignments {
    public struct Member: Sendable {
        package let contract: OpenRouterContracts.API
        package let memberId: String
    }
}

extension OpenRouter.Path.Guardrails.Policies.Assignments {
    public func member(_ memberId: String) -> OpenRouter.Path.Guardrails.Policies.Assignments.Member { .init(contract: contract, memberId: memberId) }
}

extension OpenRouter.Path.Guardrails.Policies.Assignments.Member {
    public func get(
        policyType: OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.GetQuery.PolicyType,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.GuardrailPolicyAssignmentResponse {
        try await self.contract.guardrails.policies.assignments.members.get(
            memberId: self.memberId,
            OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.GetQuery(policyType: policyType, workspaceId: workspaceId)
        )
    }

    public func replace(
        assigned: Bool,
        expectedAssignment: OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.Replace.ExpectedAssignment,
        policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        policyType: OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.Replace.PolicyType,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ChangeGuardrailPolicyAssignmentResponse {
        try await self.contract.guardrails.policies.assignments.members.replace(
            memberId: self.memberId,
            OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.Replace(
                assigned: assigned,
                expectedAssignment: expectedAssignment,
                policyId: policyId,
                policyType: policyType,
                workspaceId: workspaceId
            )
        )
    }
}
