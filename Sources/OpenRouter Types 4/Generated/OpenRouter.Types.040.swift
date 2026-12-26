public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnifiedBenchmarksDAItem: Hashable, Sendable, JSON.Coded {
        public var arena: String
        public var category: String
        public var displayName: String
        public var elo: Double
        public var modelPermaslug: String
        public let source: OpenRouter.UnifiedBenchmarksDAItem.Source
        public var tournamentStats: OpenRouter.UnifiedBenchmarksDAItem.TournamentStats
        public var winRate: Double
        public var avgGenerationTimeMs: Double?
        public var pricing: OpenRouter.UnifiedBenchmarkPricing?

        public init(
            arena: String,
            category: String,
            displayName: String,
            elo: Double,
            modelPermaslug: String,
            tournamentStats: OpenRouter.UnifiedBenchmarksDAItem.TournamentStats,
            winRate: Double,
            avgGenerationTimeMs: Double? = nil,
            pricing: OpenRouter.UnifiedBenchmarkPricing? = nil
        ) {
            self.arena = arena
            self.category = category
            self.displayName = displayName
            self.elo = elo
            self.modelPermaslug = modelPermaslug
            self.tournamentStats = tournamentStats
            self.winRate = winRate
            self.avgGenerationTimeMs = avgGenerationTimeMs
            self.pricing = pricing
            self.source = .designArena
        }

        private init(
            arena: String,
            category: String,
            displayName: String,
            elo: Double,
            modelPermaslug: String,
            source: OpenRouter.UnifiedBenchmarksDAItem.Source,
            tournamentStats: OpenRouter.UnifiedBenchmarksDAItem.TournamentStats,
            winRate: Double,
            avgGenerationTimeMs: Double?,
            pricing: OpenRouter.UnifiedBenchmarkPricing?
        ) {
            self.arena = arena
            self.category = category
            self.displayName = displayName
            self.elo = elo
            self.modelPermaslug = modelPermaslug
            self.source = source
            self.tournamentStats = tournamentStats
            self.winRate = winRate
            self.avgGenerationTimeMs = avgGenerationTimeMs
            self.pricing = pricing
        }
    }
}

extension OpenRouter.UnifiedBenchmarksDAItem.Source {
    public var description: String { rawValue }
}

extension OpenRouter.UnifiedBenchmarksDAItem {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case designArena = "design-arena"
    }
}

extension OpenRouter.UnifiedBenchmarksDAItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TournamentStats: Hashable, Sendable, JSON.Coded {
        public var firstPlace: Int64?
        public var fourthPlace: Int64?
        public var secondPlace: Int64?
        public var thirdPlace: Int64?
        public var total: Int64?

        public init(firstPlace: Int64? = nil, fourthPlace: Int64? = nil, secondPlace: Int64? = nil, thirdPlace: Int64? = nil, total: Int64? = nil) {
            self.firstPlace = firstPlace
            self.fourthPlace = fourthPlace
            self.secondPlace = secondPlace
            self.thirdPlace = thirdPlace
            self.total = total
        }
    }
}
