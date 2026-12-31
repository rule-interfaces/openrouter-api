public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechGenerationUsage: Hashable, Sendable, JSON.Coded {
        public var cost: Double?
        public var inputCharacters: Int64?
        public var isByok: Bool?

        public init(cost: Double? = nil, inputCharacters: Int64? = nil, isByok: Bool? = nil) {
            self.cost = cost
            self.inputCharacters = inputCharacters
            self.isByok = isByok
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechStreamTiming: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var start: Double
        public var end: Double

        public init(text: String, start: Double, end: Double) {
            self.text = text
            self.start = start
            self.end = end
        }
    }
}
