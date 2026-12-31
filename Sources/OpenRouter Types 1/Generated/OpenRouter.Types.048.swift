public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUnassignMembersResponse: Hashable, Sendable, JSON.Coded {
        public var unassignedCount: Int64

        public init(unassignedCount: Int64) {
            self.unassignedCount = unassignedCount
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkAssignMembersResponse: Hashable, Sendable, JSON.Coded {
        public var assignedCount: Int64

        public init(assignedCount: Int64) {
            self.assignedCount = assignedCount
        }
    }
}
