import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Workspaces.Item.Members {
    public struct Remove: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: String
    }
}

extension OpenRouter.Path.Workspaces.Item.Members {
    public var remove: OpenRouter.Path.Workspaces.Item.Members.Remove { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Workspaces.Item.Members.Remove {
    public func create(userIds: [String]) async throws(OpenRouter.Failure) -> OpenRouter.BulkRemoveWorkspaceMembersResponse {
        try await self.contract.workspaces.members.remove.create(id: self.id, OpenRouterContracts3.Workspaces.Members.Remove.Request.Create(userIds: userIds))
    }
}
