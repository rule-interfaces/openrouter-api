public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PercentileThroughputCutoffs: Hashable, Sendable, JSON.Coded {
        public var p50: Double?
        public var p75: Double?
        public var p90: Double?
        public var p99: Double?

        public init(p50: Double? = nil, p75: Double? = nil, p90: Double? = nil, p99: Double? = nil) {
            self.p50 = p50
            self.p75 = p75
            self.p90 = p90
            self.p99 = p99
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechTurn: Hashable, Sendable, JSON.Coded {
        public var text: String
        public var instructions: String?
        public var voice: String?

        public init(text: String, instructions: String? = nil, voice: String? = nil) {
            self.text = text
            self.instructions = instructions
            self.voice = voice
        }
    }
}
