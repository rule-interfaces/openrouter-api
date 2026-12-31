public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppRankingsItem: Hashable, Sendable, JSON.Coded {
        public var appId: Int64
        public var appName: String
        public var rank: Int64
        public var totalRequests: Int64
        public var totalTokens: String

        public init(appId: Int64, appName: String, rank: Int64, totalRequests: Int64, totalTokens: String) {
            self.appId = appId
            self.appName = appName
            self.rank = rank
            self.totalRequests = totalRequests
            self.totalTokens = totalTokens
        }
    }
}
