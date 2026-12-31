public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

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
