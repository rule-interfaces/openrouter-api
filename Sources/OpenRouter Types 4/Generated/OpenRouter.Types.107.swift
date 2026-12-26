public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatStreamDelta: Hashable, Sendable, JSON.Coded {
        public var audio: OpenRouter.ChatStreamDelta.Audio?
        public var content: String?
        public var reasoning: String?
        public var reasoningDetails: [OpenRouter.ReasoningDetailUnion]?
        public var refusal: String?
        public var role: String?
        public var toolCalls: [OpenRouter.ChatStreamToolCall]?

        public init(
            audio: OpenRouter.ChatStreamDelta.Audio? = nil,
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

extension OpenRouter.ChatStreamDelta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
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
