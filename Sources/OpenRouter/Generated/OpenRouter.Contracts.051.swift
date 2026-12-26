import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path {
    public struct ExternalUsers: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var externalUsers: OpenRouter.Path.ExternalUsers { .init(contract: contract) }
}

extension OpenRouter.Path.ExternalUsers {
    public func list(offset: Int64? = nil, limit: Int64? = nil, user: String? = nil, includeInactive: Bool? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ListExternalUsersResponse {
        try await self.contract.externalUsers.list(OpenRouterContracts2.ExternalUsers.Request.ListQuery(offset: offset, limit: limit, user: user, includeInactive: includeInactive))
    }

    public func create(user: String) async throws(OpenRouter.Failure) -> OpenRouter.ExternalUserResponse {
        try await self.contract.externalUsers.create(OpenRouterContracts2.ExternalUsers.Request.Create(user: user))
    }
}
