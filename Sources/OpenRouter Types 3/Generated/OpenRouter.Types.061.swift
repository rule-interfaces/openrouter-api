public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWorkspaceBudgetsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.WorkspaceBudget]
        public var includeByokInBudgets: Bool?

        public init(data: [OpenRouter.WorkspaceBudget], includeByokInBudgets: Bool? = nil) {
            self.data = data
            self.includeByokInBudgets = includeByokInBudgets
        }
    }
}
