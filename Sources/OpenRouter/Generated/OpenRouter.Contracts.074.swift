public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path.Guardrails.Policies.Budget {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Guardrails.Policies.Budget {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> OpenRouter.Path.Guardrails.Policies.Budget.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Guardrails.Policies.Budget.Item {
    public func get(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.BudgetGuardrailPolicyDetailResponse {
        try await self.contract.guardrails.policies.budget.get(id: self.id, OpenRouterContracts2.Guardrails.Policies.Budget.Request.GetQuery(workspaceId: workspaceId))
    }

    public func replace(
        config: OpenRouter.GuardrailBudgetPolicyAuthoringConfig,
        name: String,
        apiKeyHashes: [String]? = nil,
        isWorkspaceDefault: Bool? = nil,
        memberIds: [String]? = nil,
        optedOutApiKeyHashes: [String]? = nil,
        optedOutMemberIds: [String]? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.BudgetGuardrailPolicyResponse {
        try await self.contract.guardrails.policies.budget.replace(
            id: self.id,
            OpenRouterContracts2.Guardrails.Policies.Budget.Request.Replace(
                config: config,
                name: name,
                apiKeyHashes: apiKeyHashes,
                isWorkspaceDefault: isWorkspaceDefault,
                memberIds: memberIds,
                optedOutApiKeyHashes: optedOutApiKeyHashes,
                optedOutMemberIds: optedOutMemberIds,
                workspaceId: workspaceId
            )
        )
    }

    public func delete(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.DeleteGuardrailPolicyResponse {
        try await self.contract.guardrails.policies.budget.delete(id: self.id, OpenRouterContracts2.Guardrails.Policies.Budget.Request.DeleteQuery(workspaceId: workspaceId))
    }
}
