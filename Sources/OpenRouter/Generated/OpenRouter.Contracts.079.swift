public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Guardrails.Policies {
    public struct Moderation: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Guardrails.Policies {
    public var moderation: OpenRouter.Path.Guardrails.Policies.Moderation { .init(contract: contract) }
}

extension OpenRouter.Path.Guardrails.Policies.Moderation {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ListModerationGuardrailPoliciesResponse {
        try await self.contract.guardrails.policies.moderation.list(OpenRouterContracts2.Guardrails.Policies.Moderation.Request.ListQuery(offset: offset, limit: limit, workspaceId: workspaceId))
    }

    public func create(
        config: OpenRouter.GuardrailModerationPolicyConfig,
        name: String,
        apiKeyHashes: [String]? = nil,
        isWorkspaceDefault: Bool? = nil,
        memberIds: [String]? = nil,
        moveExistingAssignments: Bool? = nil,
        optedOutApiKeyHashes: [String]? = nil,
        optedOutMemberIds: [String]? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ModerationGuardrailPolicyResponse {
        try await self.contract.guardrails.policies.moderation.create(
            OpenRouterContracts2.Guardrails.Policies.Moderation.Request.Create(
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
