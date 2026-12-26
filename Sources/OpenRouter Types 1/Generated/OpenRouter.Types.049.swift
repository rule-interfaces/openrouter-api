public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkUnassignKeysResponse: Hashable, Sendable, JSON.Coded {
        public var unassignedCount: Int64

        public init(unassignedCount: Int64) {
            self.unassignedCount = unassignedCount
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkAssignKeysResponse: Hashable, Sendable, JSON.Coded {
        public var assignedCount: Int64

        public init(assignedCount: Int64) {
            self.assignedCount = assignedCount
        }
    }
}
