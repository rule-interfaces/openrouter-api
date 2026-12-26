public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatAssistantMessage: Hashable, Sendable, JSON.Coded {
        public let role: OpenRouter.ChatAssistantMessage.Role
        public var audio: OpenRouter.ChatAudioOutput?
        public var content: OpenRouter.ChatAssistantMessage.Content?
        public var images: [OpenRouter.ChatAssistantMessage.Images]?
        public var model: String?
        public var name: String?
        public var reasoning: String?
        public var reasoningDetails: [OpenRouter.ReasoningDetailUnion]?
        public var refusal: String?
        public var toolCalls: [OpenRouter.ChatToolCall]?

        public init(
            audio: OpenRouter.ChatAudioOutput? = nil,
            content: OpenRouter.ChatAssistantMessage.Content? = nil,
            images: [OpenRouter.ChatAssistantMessage.Images]? = nil,
            model: String? = nil,
            name: String? = nil,
            reasoning: String? = nil,
            reasoningDetails: [OpenRouter.ReasoningDetailUnion]? = nil,
            refusal: String? = nil,
            toolCalls: [OpenRouter.ChatToolCall]? = nil
        ) {
            self.audio = audio
            self.content = content
            self.images = images
            self.model = model
            self.name = name
            self.reasoning = reasoning
            self.reasoningDetails = reasoningDetails
            self.refusal = refusal
            self.toolCalls = toolCalls
            self.role = .assistant
        }

        private init(
            role: OpenRouter.ChatAssistantMessage.Role,
            audio: OpenRouter.ChatAudioOutput?,
            content: OpenRouter.ChatAssistantMessage.Content?,
            images: [OpenRouter.ChatAssistantMessage.Images]?,
            model: String?,
            name: String?,
            reasoning: String?,
            reasoningDetails: [OpenRouter.ReasoningDetailUnion]?,
            refusal: String?,
            toolCalls: [OpenRouter.ChatToolCall]?
        ) {
            self.role = role
            self.audio = audio
            self.content = content
            self.images = images
            self.model = model
            self.name = name
            self.reasoning = reasoning
            self.reasoningDetails = reasoningDetails
            self.refusal = refusal
            self.toolCalls = toolCalls
        }
    }
}

extension OpenRouter.ChatAssistantMessage.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.ChatContentItems.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.ChatContentItems.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ChatAssistantMessage.Images {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension OpenRouter.ChatAssistantMessage.Role {
    public var description: String { rawValue }
}

extension OpenRouter.ChatAssistantMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.ChatContentItems])
        case other(JSON)
    }
}

extension OpenRouter.ChatAssistantMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Images: Hashable, Sendable, JSON.Coded {
        public var imageUrl: OpenRouter.ChatAssistantMessage.Images.ImageUrl

        public init(imageUrl: OpenRouter.ChatAssistantMessage.Images.ImageUrl) {
            self.imageUrl = imageUrl
        }
    }
}

extension OpenRouter.ChatAssistantMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}
