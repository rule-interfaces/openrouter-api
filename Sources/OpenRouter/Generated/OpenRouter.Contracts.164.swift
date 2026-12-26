import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path {
    public struct ExternalUser: Sendable {
        package let contract: OpenRouterContracts.API
        package let user: String
    }
}

extension OpenRouter.Path {
    public func externalUser(_ user: String) -> OpenRouter.Path.ExternalUser { .init(contract: contract, user: user) }
}

extension OpenRouter.Path.ExternalUser {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.ExternalUserResponse { try await self.contract.externalUsers.get(user: self.user) }

    public func update(isActive: Bool) async throws(OpenRouter.Failure) -> OpenRouter.ExternalUserResponse {
        try await self.contract.externalUsers.update(user: self.user, OpenRouterContracts2.ExternalUsers.Request.Update(isActive: isActive))
    }

    public func delete() async throws(OpenRouter.Failure) { try await self.contract.externalUsers.delete(user: self.user) }
}
