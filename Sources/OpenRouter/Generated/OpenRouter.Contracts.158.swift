import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Workspaces.Item.Members {
    public struct Add: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: String
    }
}

extension OpenRouter.Path.Workspaces.Item.Members {
    public var add: OpenRouter.Path.Workspaces.Item.Members.Add { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Workspaces.Item.Members.Add {
    public func create(userIds: [String]) async throws(OpenRouter.Failure) -> OpenRouter.BulkAddWorkspaceMembersResponse {
        try await self.contract.workspaces.members.add.create(id: self.id, OpenRouterContracts3.Workspaces.Members.Add.Request.Create(userIds: userIds))
    }
}
