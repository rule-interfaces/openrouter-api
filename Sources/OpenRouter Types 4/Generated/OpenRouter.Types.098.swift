public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatStreamDelta: Hashable, Sendable, JSON.Coded {
        public var audio: OpenRouter.ChatAudioOutput?
        public var content: String?
        public var reasoning: String?
        public var reasoningDetails: [OpenRouter.ReasoningDetailUnion]?
        public var refusal: String?
        public var role: String?
        public var toolCalls: [OpenRouter.ChatStreamToolCall]?

        public init(
            audio: OpenRouter.ChatAudioOutput? = nil,
            content: String? = nil,
            reasoning: String? = nil,
            reasoningDetails: [OpenRouter.ReasoningDetailUnion]? = nil,
            refusal: String? = nil,
            role: String? = nil,
            toolCalls: [OpenRouter.ChatStreamToolCall]? = nil
        ) {
            self.audio = audio
            self.content = content
            self.reasoning = reasoning
            self.reasoningDetails = reasoningDetails
            self.refusal = refusal
            self.role = role
            self.toolCalls = toolCalls
        }
    }
}
