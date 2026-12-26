public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DABenchmarkEntry: Hashable, Sendable, JSON.Coded {
        public var arena: String
        public var category: String
        public var elo: Double
        public var rank: Int64
        public var winRate: Double

        public init(arena: String, category: String, elo: Double, rank: Int64, winRate: Double) {
            self.arena = arena
            self.category = category
            self.elo = elo
            self.rank = rank
            self.winRate = winRate
        }
    }
}
