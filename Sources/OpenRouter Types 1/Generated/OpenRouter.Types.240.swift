public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatTokenLogprob: Hashable, Sendable, JSON.Coded {
        public var logprob: Double
        public var token: String
        public var topLogprobs: [OpenRouter.ChatTokenLogprob.TopLogprobs]
        public var bytes: [Int64]?

        public init(logprob: Double, token: String, topLogprobs: [OpenRouter.ChatTokenLogprob.TopLogprobs], bytes: [Int64]? = nil) {
            self.logprob = logprob
            self.token = token
            self.topLogprobs = topLogprobs
            self.bytes = bytes
        }
    }
}

extension OpenRouter.ChatTokenLogprob {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopLogprobs: Hashable, Sendable, JSON.Coded {
        public var logprob: Double
        public var token: String
        public var bytes: [Int64]?

        public init(logprob: Double, token: String, bytes: [Int64]? = nil) {
            self.logprob = logprob
            self.token = token
            self.bytes = bytes
        }
    }
}
