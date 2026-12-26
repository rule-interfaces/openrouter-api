import OpenRouter_Contracts_3
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Workspace {
    public struct Budgets: Sendable {
        package let contract: OpenRouterContracts.API
        package let workspaceRef: String
    }
}

extension OpenRouter.Path.Workspace {
    public var budgets: OpenRouter.Path.Workspace.Budgets { .init(contract: contract, workspaceRef: workspaceRef) }
}

extension OpenRouter.Path.Workspace.Budgets {
    public func list() async throws(OpenRouter.Failure) -> OpenRouter.ListWorkspaceBudgetsResponse { try await self.contract.workspaces.budgets.list(workspaceRef: self.workspaceRef) }
}
