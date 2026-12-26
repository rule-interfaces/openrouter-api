public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter.Path.Guardrails.Policies {
    public struct Capacity: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Guardrails.Policies {
    public var capacity: OpenRouter.Path.Guardrails.Policies.Capacity { .init(contract: contract) }
}

extension OpenRouter.Path.Guardrails.Policies.Capacity {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ListCapacityGuardrailPoliciesResponse {
        try await self.contract.guardrails.policies.capacity.list(OpenRouterContracts2.Guardrails.Policies.Capacity.Request.ListQuery(offset: offset, limit: limit, workspaceId: workspaceId))
    }

    public func create(
        config: OpenRouter.GuardrailCapacityPolicyAuthoringConfig,
        name: String,
        apiKeyHashes: [String]? = nil,
        isWorkspaceDefault: Bool? = nil,
        memberIds: [String]? = nil,
        moveExistingAssignments: Bool? = nil,
        optedOutApiKeyHashes: [String]? = nil,
        optedOutMemberIds: [String]? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.CapacityGuardrailPolicyResponse {
        try await self.contract.guardrails.policies.capacity.create(
            OpenRouterContracts2.Guardrails.Policies.Capacity.Request.Create(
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
