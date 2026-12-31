public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankingsDailyItem: Hashable, Sendable, JSON.Coded {
        public var date: String
        public var modelPermaslug: String
        public var totalTokens: String

        public init(date: String, modelPermaslug: String, totalTokens: String) {
            self.date = date
            self.modelPermaslug = modelPermaslug
            self.totalTokens = totalTokens
        }
    }
}
