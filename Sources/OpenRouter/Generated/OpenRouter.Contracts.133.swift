public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Scim {
    public struct GroupMappings: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Scim {
    public var groupMappings: OpenRouter.Path.Scim.GroupMappings { .init(contract: contract) }
}

extension OpenRouter.Path.Scim.GroupMappings {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ListScimGroupMappingsResponse {
        try await self.contract.scim.groupMappings.list(OpenRouterContracts3.Scim.GroupMappings.Request.ListQuery(offset: offset, limit: limit))
    }

    public func create(
        role: OpenRouterContracts3.Scim.GroupMappings.Request.Create.Role,
        scimGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreateScimGroupMappingResponse {
        try await self.contract.scim.groupMappings.create(OpenRouterContracts3.Scim.GroupMappings.Request.Create(role: role, scimGroupId: scimGroupId, workspaceId: workspaceId))
    }
}
