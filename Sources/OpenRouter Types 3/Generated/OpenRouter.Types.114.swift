public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatTokenLogprobs: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouter.ChatTokenLogprob]?
        public var refusal: [OpenRouter.ChatTokenLogprob]?

        public init(content: [OpenRouter.ChatTokenLogprob]? = nil, refusal: [OpenRouter.ChatTokenLogprob]? = nil) {
            self.content = content
            self.refusal = refusal
        }
    }
}
