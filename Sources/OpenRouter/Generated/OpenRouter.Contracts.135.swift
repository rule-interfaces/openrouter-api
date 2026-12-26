import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Scim {
    public struct Groups: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Scim {
    public var groups: OpenRouter.Path.Scim.Groups { .init(contract: contract) }
}

extension OpenRouter.Path.Scim.Groups {
    public func list(offset: Int64? = nil, limit: Int64? = nil, displayName: String? = nil, externalId: String? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ListScimGroupsResponse {
        try await self.contract.scim.groups.list(OpenRouterContracts3.Scim.Groups.Request.ListQuery(offset: offset, limit: limit, displayName: displayName, externalId: externalId))
    }
}
