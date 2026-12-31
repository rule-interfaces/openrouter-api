public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatAudioOutput: Hashable, Sendable, JSON.Coded {
        public var data: String?
        public var expiresAt: Int64?
        public var id: String?
        public var transcript: String?

        public init(data: String? = nil, expiresAt: Int64? = nil, id: String? = nil, transcript: String? = nil) {
            self.data = data
            self.expiresAt = expiresAt
            self.id = id
            self.transcript = transcript
        }
    }
}
