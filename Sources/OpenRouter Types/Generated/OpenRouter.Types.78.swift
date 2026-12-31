public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputMessage: Hashable, Sendable, JSON.Coded {
        public var content: [OpenRouter.OutputMessage.Content]
        public var id: String
        public let role: OpenRouter.OutputMessage.Role
        public let type: OpenRouter.OutputMessage.TypeValue
        public var phase: OpenRouter.OutputMessage.Phase?
        public var status: OpenRouter.OutputMessage.Status?

        public init(content: [OpenRouter.OutputMessage.Content], id: String, phase: OpenRouter.OutputMessage.Phase? = nil, status: OpenRouter.OutputMessage.Status? = nil) {
            self.content = content
            self.id = id
            self.phase = phase
            self.status = status
            self.role = .assistant
            self.type = .message
        }

        private init(
            content: [OpenRouter.OutputMessage.Content],
            id: String,
            role: OpenRouter.OutputMessage.Role,
            type: OpenRouter.OutputMessage.TypeValue,
            phase: OpenRouter.OutputMessage.Phase?,
            status: OpenRouter.OutputMessage.Status?
        ) {
            self.content = content
            self.id = id
            self.role = role
            self.type = type
            self.phase = phase
            self.status = status
        }
    }
}

extension OpenRouter.OutputMessage.Content {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") { return .responseOutputText(try OpenRouter.ResponseOutputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .openAiResponsesRefusalContent(try OpenRouter.OpenAIResponsesRefusalContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .responseOutputText(let value): try OpenRouter.ResponseOutputText.coder.json(value)
                case .openAiResponsesRefusalContent(let value): try OpenRouter.OpenAIResponsesRefusalContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OutputMessage.Phase {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("commentary")].contains(json) { return .commentary(try String.coder.parse(json: json)) }
                if json.isString && [.string("final_answer")].contains(json) { return .finalAnswer(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .commentary(let value): try String.coder.json(value)
                case .finalAnswer(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OutputMessage.Role {
    public var description: String { rawValue }
}

extension OpenRouter.OutputMessage.Status {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("completed")].contains(json) { return .completed(try String.coder.parse(json: json)) }
                if json.isString && [.string("incomplete")].contains(json) { return .incomplete(try String.coder.parse(json: json)) }
                if json.isString && [.string("in_progress")].contains(json) { return .inProgress(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .completed(let value): try String.coder.json(value)
                case .incomplete(let value): try String.coder.json(value)
                case .inProgress(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OutputMessage.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputMessage {
    public enum Content: Hashable, Sendable, JSON.Coded {
        indirect case responseOutputText(OpenRouter.ResponseOutputText)
        indirect case openAiResponsesRefusalContent(OpenRouter.OpenAIResponsesRefusalContent)
        case other(JSON)
    }
}

extension OpenRouter.OutputMessage {
    public enum Phase: Hashable, Sendable, JSON.Coded {
        indirect case commentary(String)
        indirect case finalAnswer(String)
        case other(JSON)
    }
}

extension OpenRouter.OutputMessage {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension OpenRouter.OutputMessage {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case completed(String)
        indirect case incomplete(String)
        indirect case inProgress(String)
        case other(JSON)
    }
}

extension OpenRouter.OutputMessage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case message
    }
}
