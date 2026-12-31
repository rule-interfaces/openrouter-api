public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlignmentChatRejected: Hashable, Sendable, JSON.Coded {
        public let role: OpenRouter.AlignmentChatRejected.Role
        public var audio: OpenRouter.AlignmentChatAudio?
        public var content: String?
        public var images: [OpenRouter.AlignmentChatImage]?
        public var refusal: String?
        public var toolCalls: [OpenRouter.AlignmentChatToolCall]?

        public init(
            audio: OpenRouter.AlignmentChatAudio? = nil,
            content: String? = nil,
            images: [OpenRouter.AlignmentChatImage]? = nil,
            refusal: String? = nil,
            toolCalls: [OpenRouter.AlignmentChatToolCall]? = nil
        ) {
            self.audio = audio
            self.content = content
            self.images = images
            self.refusal = refusal
            self.toolCalls = toolCalls
            self.role = .assistant
        }

        private init(
            role: OpenRouter.AlignmentChatRejected.Role,
            audio: OpenRouter.AlignmentChatAudio?,
            content: String?,
            images: [OpenRouter.AlignmentChatImage]?,
            refusal: String?,
            toolCalls: [OpenRouter.AlignmentChatToolCall]?
        ) {
            self.role = role
            self.audio = audio
            self.content = content
            self.images = images
            self.refusal = refusal
            self.toolCalls = toolCalls
        }
    }
}

extension OpenRouter.AlignmentChatRejected.Role {
    public var description: String { rawValue }
}

extension OpenRouter.AlignmentChatRejected {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}
