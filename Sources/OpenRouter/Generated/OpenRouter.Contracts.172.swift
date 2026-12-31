import OpenRouter_Contracts_4
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter.Path.Workspace {
    public struct Budget: Sendable {
        package let contract: OpenRouterContracts.API
        package let workspaceRef: String
        package let interval: String
    }
}

extension OpenRouter.Path.Workspace {
    public func budget(_ interval: String) -> OpenRouter.Path.Workspace.Budget { .init(contract: contract, workspaceRef: workspaceRef, interval: interval) }
}

extension OpenRouter.Path.Workspace.Budget {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.GetWorkspaceBudgetResponse {
        try await self.contract.workspaces.budgets.get(workspaceRef: self.workspaceRef, interval: self.interval)
    }

    public func replace(limitUsd: Double, includeByokInBudgets: Bool? = nil) async throws(OpenRouter.Failure) -> OpenRouter.UpsertWorkspaceBudgetResponse {
        try await self.contract.workspaces.budgets.replace(
            workspaceRef: self.workspaceRef,
            interval: self.interval,
            OpenRouterContracts4.Workspaces.Budgets.Request.Replace(limitUsd: limitUsd, includeByokInBudgets: includeByokInBudgets)
        )
    }

    public func delete() async throws(OpenRouter.Failure) -> OpenRouter.DeleteWorkspaceBudgetResponse {
        try await self.contract.workspaces.budgets.delete(workspaceRef: self.workspaceRef, interval: self.interval)
    }
}
