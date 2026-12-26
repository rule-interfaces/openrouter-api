public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreeModelDailyRequests: Hashable, Sendable, JSON.Coded {
        public var limit: Int64
        public var remaining: Int64
        public var used: Int64

        public init(limit: Int64, remaining: Int64, used: Int64) {
            self.limit = limit
            self.remaining = remaining
            self.used = used
        }
    }
}
