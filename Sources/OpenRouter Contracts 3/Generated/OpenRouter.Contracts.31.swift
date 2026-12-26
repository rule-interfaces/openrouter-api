public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouterContracts3.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Budgets: Budgets.Interface, Sendable {
        public protocol Interface {
            func list(workspaceRef: String) async throws(OpenRouter.Failure) -> OpenRouter.ListWorkspaceBudgetsResponse
            func get(workspaceRef: String, interval: String) async throws(OpenRouter.Failure) -> OpenRouter.GetWorkspaceBudgetResponse
            func replace(
                workspaceRef: String,
                interval: String,
                _ request: OpenRouterContracts3.Workspaces.Budgets.Request.Replace
            ) async throws(OpenRouter.Failure) -> OpenRouter.UpsertWorkspaceBudgetResponse
            func delete(workspaceRef: String, interval: String) async throws(OpenRouter.Failure) -> OpenRouter.DeleteWorkspaceBudgetResponse
        }
    }
}

extension OpenRouterContracts3.Workspaces.Budgets: HTTP.Interface {}

extension OpenRouterContracts3.Workspaces.Budgets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces"
        \.workspaceRef
        "budgets"
    }
}

extension OpenRouterContracts3.Workspaces.Budgets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces"
        \.workspaceRef
        "budgets"
        \.interval
    }
}

extension OpenRouterContracts3.Workspaces.Budgets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/workspaces"
        \.workspaceRef
        "budgets"
        \.interval
        HTTP.Body.json(OpenRouterContracts3.Workspaces.Budgets.Request.Replace.self)
    }
}

extension OpenRouterContracts3.Workspaces.Budgets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/workspaces"
        \.workspaceRef
        "budgets"
        \.interval
    }
}

extension OpenRouterContracts3.Workspaces.Budgets {
    public enum Request {}
}

extension OpenRouterContracts3.Workspaces.Budgets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var limitUsd: Double
        public var includeByokInBudgets: Bool?

        public init(limitUsd: Double, includeByokInBudgets: Bool? = nil) {
            self.limitUsd = limitUsd
            self.includeByokInBudgets = includeByokInBudgets
        }
    }
}
