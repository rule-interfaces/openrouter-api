public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Scim {
    public struct OrganizationRoleMappings: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Scim {
    public var organizationRoleMappings: OpenRouter.Path.Scim.OrganizationRoleMappings { .init(contract: contract) }
}

extension OpenRouter.Path.Scim.OrganizationRoleMappings {
    public func list() async throws(OpenRouter.Failure) -> OpenRouter.ListScimOrganizationRoleMappingsResponse { try await self.contract.scim.organizationRoleMappings.list() }

    public func create(
        role: OpenRouterContracts3.Scim.OrganizationRoleMappings.Request.Create.Role,
        scimGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    ) async throws(OpenRouter.Failure) -> OpenRouter.CreateScimOrganizationRoleMappingResponse {
        try await self.contract.scim.organizationRoleMappings.create(OpenRouterContracts3.Scim.OrganizationRoleMappings.Request.Create(role: role, scimGroupId: scimGroupId))
    }
}
