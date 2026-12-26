public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct STTResponse: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var confidence: Double?
        public var duration: Double?
        public var entities: [OpenRouter.STTEntity]?
        public var language: String?
        public var languageConfidence: Double?
        public var segments: [OpenRouter.STTSegment]?
        public var task: String?
        public var usage: OpenRouter.STTUsage?
        public var words: [OpenRouter.STTWord]?

        public init(
            text: String,
            confidence: Double? = nil,
            duration: Double? = nil,
            entities: [OpenRouter.STTEntity]? = nil,
            language: String? = nil,
            languageConfidence: Double? = nil,
            segments: [OpenRouter.STTSegment]? = nil,
            task: String? = nil,
            usage: OpenRouter.STTUsage? = nil,
            words: [OpenRouter.STTWord]? = nil
        ) {
            self.text = text
            self.confidence = confidence
            self.duration = duration
            self.entities = entities
            self.language = language
            self.languageConfidence = languageConfidence
            self.segments = segments
            self.task = task
            self.usage = usage
            self.words = words
        }
    }
}
