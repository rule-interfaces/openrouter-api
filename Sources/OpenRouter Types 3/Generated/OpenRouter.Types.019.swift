public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankingsDailyResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.RankingsDailyItem]
        public var meta: OpenRouter.RankingsDailyMeta

        public init(data: [OpenRouter.RankingsDailyItem], meta: OpenRouter.RankingsDailyMeta) {
            self.data = data
            self.meta = meta
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionCostResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.SessionCostItem]
        public var meta: OpenRouter.SessionCostMeta

        public init(data: [OpenRouter.SessionCostItem], meta: OpenRouter.SessionCostMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
