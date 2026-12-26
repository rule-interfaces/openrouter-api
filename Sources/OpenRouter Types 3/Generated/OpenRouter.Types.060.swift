public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkAddWorkspaceMembersResponse: Hashable, Sendable, JSON.Coded {
        public var addedCount: Int64
        public var data: [OpenRouter.WorkspaceMember]

        public init(addedCount: Int64, data: [OpenRouter.WorkspaceMember]) {
            self.addedCount = addedCount
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWorkspaceMembersResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.WorkspaceMember]
        public var totalCount: Int64

        public init(data: [OpenRouter.WorkspaceMember], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
