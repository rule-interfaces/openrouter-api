public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamLogprob: Hashable, Sendable, JSON.Coded {
        public var logprob: Double
        public var token: String
        public var bytes: [Int64]?
        public var topLogprobs: [OpenRouter.StreamLogprobTopLogprob]?

        public init(logprob: Double, token: String, bytes: [Int64]? = nil, topLogprobs: [OpenRouter.StreamLogprobTopLogprob]? = nil) {
            self.logprob = logprob
            self.token = token
            self.bytes = bytes
            self.topLogprobs = topLogprobs
        }
    }
}
