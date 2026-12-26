public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path.Guardrails.Policies {
    public struct ModelAvailability: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Guardrails.Policies {
    public var modelAvailability: OpenRouter.Path.Guardrails.Policies.ModelAvailability { .init(contract: contract) }
}

extension OpenRouter.Path.Guardrails.Policies.ModelAvailability {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ListModelAvailabilityGuardrailPoliciesResponse {
        try await self.contract.guardrails.policies.modelAvailability.list(
            OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Request.ListQuery(offset: offset, limit: limit, workspaceId: workspaceId)
        )
    }

    public func create(
        config: OpenRouter.GuardrailModelAvailabilityPolicyAuthoringConfig,
        name: String,
        apiKeyHashes: [String]? = nil,
        isWorkspaceDefault: Bool? = nil,
        memberIds: [String]? = nil,
        moveExistingAssignments: Bool? = nil,
        optedOutApiKeyHashes: [String]? = nil,
        optedOutMemberIds: [String]? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ModelAvailabilityGuardrailPolicyResponse {
        try await self.contract.guardrails.policies.modelAvailability.create(
            OpenRouterContracts2.Guardrails.Policies.ModelAvailability.Request.Create(
                config: config,
                name: name,
                apiKeyHashes: apiKeyHashes,
                isWorkspaceDefault: isWorkspaceDefault,
                memberIds: memberIds,
                moveExistingAssignments: moveExistingAssignments,
                optedOutApiKeyHashes: optedOutApiKeyHashes,
                optedOutMemberIds: optedOutMemberIds,
                workspaceId: workspaceId
            )
        )
    }
}
