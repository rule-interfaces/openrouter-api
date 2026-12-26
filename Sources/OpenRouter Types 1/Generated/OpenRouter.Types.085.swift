public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkRemoveWorkspaceMembersResponse: Hashable, Sendable, JSON.Coded {
        public var removedCount: Int64

        public init(removedCount: Int64) {
            self.removedCount = removedCount
        }
    }
}
