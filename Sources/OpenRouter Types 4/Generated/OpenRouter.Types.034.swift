public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertWorkspaceBudgetResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.WorkspaceBudget
        public var includeByokInBudgets: Bool?

        public init(data: OpenRouter.WorkspaceBudget, includeByokInBudgets: Bool? = nil) {
            self.data = data
            self.includeByokInBudgets = includeByokInBudgets
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWorkspacesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.Workspace]
        public var totalCount: Int64

        public init(data: [OpenRouter.Workspace], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
