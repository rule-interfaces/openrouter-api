public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct STTSegment: Hashable, Sendable, JSON.Coded {
        public var end: Double
        public var id: Int64
        public var start: Double
        public var text: String
        public var avgLogprob: Double?
        public var channel: Int64?
        public var compressionRatio: Double?
        public var noSpeechProb: Double?
        public var seek: Int64?
        public var speaker: Int64?
        public var speakerLabel: String?
        public var temperature: Double?
        public var tokens: [Int64]?

        public init(
            end: Double,
            id: Int64,
            start: Double,
            text: String,
            avgLogprob: Double? = nil,
            channel: Int64? = nil,
            compressionRatio: Double? = nil,
            noSpeechProb: Double? = nil,
            seek: Int64? = nil,
            speaker: Int64? = nil,
            speakerLabel: String? = nil,
            temperature: Double? = nil,
            tokens: [Int64]? = nil
        ) {
            self.end = end
            self.id = id
            self.start = start
            self.text = text
            self.avgLogprob = avgLogprob
            self.channel = channel
            self.compressionRatio = compressionRatio
            self.noSpeechProb = noSpeechProb
            self.seek = seek
            self.speaker = speaker
            self.speakerLabel = speakerLabel
            self.temperature = temperature
            self.tokens = tokens
        }
    }
}
