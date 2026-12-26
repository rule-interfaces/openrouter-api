public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path.Scim.GroupMappings {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Scim.GroupMappings {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> OpenRouter.Path.Scim.GroupMappings.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Scim.GroupMappings.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.GetScimGroupMappingResponse { try await self.contract.scim.groupMappings.get(id: self.id) }

    public func update(role: OpenRouterContracts3.Scim.GroupMappings.Request.Update.Role) async throws(OpenRouter.Failure) -> OpenRouter.UpdateScimGroupMappingResponse {
        try await self.contract.scim.groupMappings.update(id: self.id, OpenRouterContracts3.Scim.GroupMappings.Request.Update(role: role))
    }

    public func delete(keepMembers: OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery.KeepMembers) async throws(OpenRouter.Failure) -> OpenRouter.DeleteScimGroupMappingResponse {
        try await self.contract.scim.groupMappings.delete(id: self.id, OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery(keepMembers: keepMembers))
    }
}
