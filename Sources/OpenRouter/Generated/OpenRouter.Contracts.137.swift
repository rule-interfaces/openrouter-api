import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Scim.OrganizationRoleMappings {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: String
    }
}

extension OpenRouter.Path.Scim.OrganizationRoleMappings {
    public func callAsFunction(_ id: String) -> OpenRouter.Path.Scim.OrganizationRoleMappings.Item { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Scim.OrganizationRoleMappings.Item {
    public func delete() async throws(OpenRouter.Failure) -> OpenRouter.DeleteScimOrganizationRoleMappingResponse { try await self.contract.scim.organizationRoleMappings.delete(id: self.id) }
}
