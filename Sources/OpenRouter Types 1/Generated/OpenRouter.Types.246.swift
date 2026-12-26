public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerationContentErrorAttempt: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var providerName: String?
        public var raw: String?

        public init(code: Int64, message: String, providerName: String? = nil, raw: String? = nil) {
            self.code = code
            self.message = message
            self.providerName = providerName
            self.raw = raw
        }
    }
}
