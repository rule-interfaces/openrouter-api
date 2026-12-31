public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankingsDailyMeta: Hashable, Sendable, JSON.Coded {
        public var asOf: String
        public var endDate: String
        public var startDate: String
        public let version: OpenRouter.RankingsDailyMeta.Version

        public init(asOf: String, endDate: String, startDate: String) {
            self.asOf = asOf
            self.endDate = endDate
            self.startDate = startDate
            self.version = .v1
        }

        private init(asOf: String, endDate: String, startDate: String, version: OpenRouter.RankingsDailyMeta.Version) {
            self.asOf = asOf
            self.endDate = endDate
            self.startDate = startDate
            self.version = version
        }
    }
}

extension OpenRouter.RankingsDailyMeta.Version {
    public var description: String { rawValue }
}

extension OpenRouter.RankingsDailyMeta {
    public enum Version: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case v1
    }
}
