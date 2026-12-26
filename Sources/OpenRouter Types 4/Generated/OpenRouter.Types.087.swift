public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentMessageItem: Hashable, Sendable, JSON.Coded {
        public var author: String
        public var content: [OpenRouter.AgentMessageItem.Content]
        public var recipient: String
        public let type: OpenRouter.AgentMessageItem.TypeValue
        public var agent: OpenRouter.AgentMessageItem.Agent?
        public var id: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            author: String,
            content: [OpenRouter.AgentMessageItem.Content],
            recipient: String,
            agent: OpenRouter.AgentMessageItem.Agent? = nil,
            id: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.author = author
            self.content = content
            self.recipient = recipient
            self.agent = agent
            self.id = id
            self.additional = additional
            self.type = .agentMessage
        }

        private init(
            author: String,
            content: [OpenRouter.AgentMessageItem.Content],
            recipient: String,
            type: OpenRouter.AgentMessageItem.TypeValue,
            agent: OpenRouter.AgentMessageItem.Agent?,
            id: String?,
            additional: [String: JSON]
        ) {
            self.author = author
            self.content = content
            self.recipient = recipient
            self.type = type
            self.agent = agent
            self.id = id
            self.additional = additional
        }
    }
}

extension OpenRouter.AgentMessageItem.Content.InputImage.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "high": .high
            case "low": .low
            case "original": .original
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .high: "high"
        case .low: "low"
        case .original: "original"
        case .other(let value): value
        }
    }
}

extension OpenRouter.AgentMessageItem.Content.InputImage.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AgentMessageItem.Content.InputImage {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case high
        case low
        case original
        case other(String)
    }
}

extension OpenRouter.AgentMessageItem.Content.InputImage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputImage = "input_image"
    }
}

extension OpenRouter.AgentMessageItem.Content.EncryptedContent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AgentMessageItem.Content.EncryptedContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedContent = "encrypted_content"
    }
}

extension OpenRouter.AgentMessageItem.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputText(try OpenRouter.InputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImage(try OpenRouter.AgentMessageItem.Content.InputImage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("encrypted_content") { return .encryptedContent(try OpenRouter.AgentMessageItem.Content.EncryptedContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inputText(let value): try OpenRouter.InputText.coder.json(value)
                case .inputImage(let value): try OpenRouter.AgentMessageItem.Content.InputImage.coder.json(value)
                case .encryptedContent(let value): try OpenRouter.AgentMessageItem.Content.EncryptedContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.AgentMessageItem.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputImage: Hashable, Sendable, JSON.Coded {
        public var detail: OpenRouter.AgentMessageItem.Content.InputImage.Detail
        public let type: OpenRouter.AgentMessageItem.Content.InputImage.TypeValue
        public var fileId: String?
        public var imageUrl: String?
        public var promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint?

        public init(detail: OpenRouter.AgentMessageItem.Content.InputImage.Detail, fileId: String? = nil, imageUrl: String? = nil, promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint? = nil) {
            self.detail = detail
            self.fileId = fileId
            self.imageUrl = imageUrl
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.type = .inputImage
        }

        private init(
            detail: OpenRouter.AgentMessageItem.Content.InputImage.Detail,
            type: OpenRouter.AgentMessageItem.Content.InputImage.TypeValue,
            fileId: String?,
            imageUrl: String?,
            promptCacheBreakpoint: OpenRouter.PromptCacheBreakpoint?
        ) {
            self.detail = detail
            self.type = type
            self.fileId = fileId
            self.imageUrl = imageUrl
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenRouter.AgentMessageItem.Content {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EncryptedContent: Hashable, Sendable, JSON.Coded {
        public var encryptedContent: String
        public let type: OpenRouter.AgentMessageItem.Content.EncryptedContent.TypeValue
        @Rest
        public var additional: [String: JSON]

        public init(encryptedContent: String, additional: [String: JSON] = [:]) {
            self.encryptedContent = encryptedContent
            self.additional = additional
            self.type = .encryptedContent
        }

        private init(encryptedContent: String, type: OpenRouter.AgentMessageItem.Content.EncryptedContent.TypeValue, additional: [String: JSON]) {
            self.encryptedContent = encryptedContent
            self.type = type
            self.additional = additional
        }
    }
}

extension OpenRouter.AgentMessageItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AgentMessageItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Agent: Hashable, Sendable, JSON.Coded {
        public var agentName: String
        @Rest
        public var additional: [String: JSON]

        public init(agentName: String, additional: [String: JSON] = [:]) {
            self.agentName = agentName
            self.additional = additional
        }
    }
}

extension OpenRouter.AgentMessageItem {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case inputText(OpenRouter.InputText)
        indirect case inputImage(OpenRouter.AgentMessageItem.Content.InputImage)
        indirect case encryptedContent(OpenRouter.AgentMessageItem.Content.EncryptedContent)
        case other(JSON)
    }
}

extension OpenRouter.AgentMessageItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentMessage = "agent_message"
    }
}
