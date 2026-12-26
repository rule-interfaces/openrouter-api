public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreditPurchaseResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.CreditPurchase

        public init(data: OpenRouter.CreditPurchase) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppRankingsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.AppRankingsItem]
        public var meta: OpenRouter.RankingsDailyMeta

        public init(data: [OpenRouter.AppRankingsItem], meta: OpenRouter.RankingsDailyMeta) {
            self.data = data
            self.meta = meta
        }
    }
}
