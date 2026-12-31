public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultParameters: Hashable, Sendable, JSON.Coded {
        public var frequencyPenalty: Double?
        public var presencePenalty: Double?
        public var repetitionPenalty: Double?
        public var temperature: Double?
        public var topK: Int64?
        public var topP: Double?

        public init(frequencyPenalty: Double? = nil, presencePenalty: Double? = nil, repetitionPenalty: Double? = nil, temperature: Double? = nil, topK: Int64? = nil, topP: Double? = nil) {
            self.frequencyPenalty = frequencyPenalty
            self.presencePenalty = presencePenalty
            self.repetitionPenalty = repetitionPenalty
            self.temperature = temperature
            self.topK = topK
            self.topP = topP
        }
    }
}
