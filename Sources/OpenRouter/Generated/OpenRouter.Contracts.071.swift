public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Guardrails.Policies.Assignments {
    public struct ScimGroup: Sendable {
        package let contract: OpenRouterContracts.API
        package let mappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Guardrails.Policies.Assignments {
    public func scimGroup(_ mappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> OpenRouter.Path.Guardrails.Policies.Assignments.ScimGroup { .init(contract: contract, mappingId: mappingId) }
}

extension OpenRouter.Path.Guardrails.Policies.Assignments.ScimGroup {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.ScimGroupPolicyAssignmentResponse {
        try await self.contract.guardrails.policies.assignments.scimGroups.get(mappingId: self.mappingId)
    }

    public func update(
        budget: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        modelAvailability: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        moderation: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        rateLimit: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ScimGroupPolicyAssignmentResponse {
        try await self.contract.guardrails.policies.assignments.scimGroups.update(
            mappingId: self.mappingId,
            OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.Request.Update(budget: budget, modelAvailability: modelAvailability, moderation: moderation, rateLimit: rateLimit)
        )
    }
}
