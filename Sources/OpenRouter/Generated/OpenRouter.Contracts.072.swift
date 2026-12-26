public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Guardrails.Policies.Assignments.ScimGroup {
    public struct OptOuts: Sendable {
        package let contract: OpenRouterContracts.API
        package let mappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Guardrails.Policies.Assignments.ScimGroup {
    public var optOuts: OpenRouter.Path.Guardrails.Policies.Assignments.ScimGroup.OptOuts { .init(contract: contract, mappingId: mappingId) }
}

extension OpenRouter.Path.Guardrails.Policies.Assignments.ScimGroup.OptOuts {
    public func list() async throws(OpenRouter.Failure) -> OpenRouter.ListScimGroupOptOutsResponse {
        try await self.contract.guardrails.policies.assignments.scimGroups.optOuts.list(mappingId: self.mappingId)
    }

    public func delete(
        userId: String,
        policyType: OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.Request.DeleteQuery.PolicyType
    ) async throws(OpenRouter.Failure) -> OpenRouter.DeleteScimGroupOptOutResponse {
        try await self.contract.guardrails.policies.assignments.scimGroups.optOuts.delete(
            mappingId: self.mappingId,
            OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.Request.DeleteQuery(userId: userId, policyType: policyType)
        )
    }
}
