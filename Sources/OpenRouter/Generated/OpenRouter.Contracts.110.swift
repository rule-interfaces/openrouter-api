public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Organization {
    public struct Members: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Organization {
    public var members: OpenRouter.Path.Organization.Members { .init(contract: contract) }
}

extension OpenRouter.Path.Organization.Members {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Organization.Members.Reply.List {
        try await self.contract.organization.members.list(OpenRouterContracts2.Organization.Members.Request.ListQuery(offset: offset, limit: limit))
    }
}
