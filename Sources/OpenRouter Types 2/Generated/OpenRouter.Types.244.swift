public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamLogprobTopLogprob: Hashable, Sendable, JSON.Coded {
        public var bytes: [Int64]?
        public var logprob: Double?
        public var token: String?

        public init(bytes: [Int64]? = nil, logprob: Double? = nil, token: String? = nil) {
            self.bytes = bytes
            self.logprob = logprob
            self.token = token
        }
    }
}
