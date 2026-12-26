import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Workspaces.Item {
    public struct Members: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: String
    }
}

extension OpenRouter.Path.Workspaces.Item {
    public var members: OpenRouter.Path.Workspaces.Item.Members { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Workspaces.Item.Members {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ListWorkspaceMembersResponse {
        try await self.contract.workspaces.members.list(id: self.id, OpenRouterContracts3.Workspaces.Members.Request.ListQuery(offset: offset, limit: limit))
    }
}
