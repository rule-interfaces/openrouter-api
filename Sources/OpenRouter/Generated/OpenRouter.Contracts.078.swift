public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path.Guardrails.Policies.ModelAvailability {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Guardrails.Policies.ModelAvailability {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> OpenRouter.Path.Guardrails.Policies.ModelAvailability.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Guardrails.Policies.ModelAvailability.Item {
    public func get(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ModelAvailabilityGuardrailPolicyDetailResponse {
        try await self.contract.guardrails.policies.modelAvailability.get(id: self.id, OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Request.GetQuery(workspaceId: workspaceId))
    }

    public func replace(
        config: OpenRouter.GuardrailModelAvailabilityPolicyAuthoringConfig,
        name: String,
        apiKeyHashes: [String]? = nil,
        isWorkspaceDefault: Bool? = nil,
        memberIds: [String]? = nil,
        optedOutApiKeyHashes: [String]? = nil,
        optedOutMemberIds: [String]? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ModelAvailabilityGuardrailPolicyResponse {
        try await self.contract.guardrails.policies.modelAvailability.replace(
            id: self.id,
            OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Request.Replace(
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
        try await self.contract.guardrails.policies.modelAvailability.delete(id: self.id, OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Request.DeleteQuery(workspaceId: workspaceId))
    }
}
