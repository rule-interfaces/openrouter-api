public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlignmentChatAudio: Hashable, Sendable, JSON.Coded {
        public var transcript: String
        public var id: String?

        public init(transcript: String, id: String? = nil) {
            self.transcript = transcript
            self.id = id
        }
    }
}
