public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsEvidence: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var score: Double
        public var sources: [OpenRouter.DecisionsEvidenceSource]
        public var start: Int64
        public var text: String
        public var nativeSources: [OpenRouter.DecisionsNativeEvidenceSource]?

        public init(end: Int64, score: Double, sources: [OpenRouter.DecisionsEvidenceSource], start: Int64, text: String, nativeSources: [OpenRouter.DecisionsNativeEvidenceSource]? = nil) {
            self.end = end
            self.score = score
            self.sources = sources
            self.start = start
            self.text = text
            self.nativeSources = nativeSources
        }
    }
}
