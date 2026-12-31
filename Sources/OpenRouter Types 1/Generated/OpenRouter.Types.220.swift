public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FusionAnalysisResult: Hashable, Sendable, JSON.Coded {
        public var blindSpots: [String]
        public var consensus: [String]
        public var contradictions: [OpenRouter.FusionAnalysisResult.Contradictions]
        public var partialCoverage: [OpenRouter.FusionAnalysisResult.PartialCoverage]
        public var uniqueInsights: [OpenRouter.FusionAnalysisResult.UniqueInsights]

        public init(
            blindSpots: [String],
            consensus: [String],
            contradictions: [OpenRouter.FusionAnalysisResult.Contradictions],
            partialCoverage: [OpenRouter.FusionAnalysisResult.PartialCoverage],
            uniqueInsights: [OpenRouter.FusionAnalysisResult.UniqueInsights]
        ) {
            self.blindSpots = blindSpots
            self.consensus = consensus
            self.contradictions = contradictions
            self.partialCoverage = partialCoverage
            self.uniqueInsights = uniqueInsights
        }
    }
}

extension OpenRouter.FusionAnalysisResult.Contradictions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stances: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var stance: String

        public init(model: String, stance: String) {
            self.model = model
            self.stance = stance
        }
    }
}

extension OpenRouter.FusionAnalysisResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Contradictions: Hashable, Sendable, JSON.Coded {
        public var stances: [OpenRouter.FusionAnalysisResult.Contradictions.Stances]
        public var topic: String

        public init(stances: [OpenRouter.FusionAnalysisResult.Contradictions.Stances], topic: String) {
            self.stances = stances
            self.topic = topic
        }
    }
}

extension OpenRouter.FusionAnalysisResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartialCoverage: Hashable, Sendable, JSON.Coded {
        public var models: [String]
        public var point: String

        public init(models: [String], point: String) {
            self.models = models
            self.point = point
        }
    }
}

extension OpenRouter.FusionAnalysisResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UniqueInsights: Hashable, Sendable, JSON.Coded {
        public var insight: String
        public var model: String

        public init(insight: String, model: String) {
            self.insight = insight
            self.model = model
        }
    }
}
