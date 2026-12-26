public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentPartAddedEvent: Hashable, Sendable, JSON.Coded {
        public var contentIndex: Int64
        public var itemId: String
        public var outputIndex: Int64
        public var part: OpenRouter.ContentPartAddedEvent.Part
        public var sequenceNumber: Int64
        public let type: OpenRouter.ContentPartAddedEvent.TypeValue

        public init(contentIndex: Int64, itemId: String, outputIndex: Int64, part: OpenRouter.ContentPartAddedEvent.Part, sequenceNumber: Int64) {
            self.contentIndex = contentIndex
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.part = part
            self.sequenceNumber = sequenceNumber
            self.type = .responseContentPartAdded
        }

        private init(contentIndex: Int64, itemId: String, outputIndex: Int64, part: OpenRouter.ContentPartAddedEvent.Part, sequenceNumber: Int64, type: OpenRouter.ContentPartAddedEvent.TypeValue) {
            self.contentIndex = contentIndex
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.part = part
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.ContentPartAddedEvent.Part {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("output_text") { return .responseOutputText(try OpenRouter.ResponseOutputText.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("reasoning_text") { return .reasoningTextContent(try OpenRouter.ReasoningTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .openAiResponsesRefusalContent(try OpenRouter.OpenAIResponsesRefusalContent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .responseOutputText(let value): try OpenRouter.ResponseOutputText.coder.json(value)
                case .reasoningTextContent(let value): try OpenRouter.ReasoningTextContent.coder.json(value)
                case .openAiResponsesRefusalContent(let value): try OpenRouter.OpenAIResponsesRefusalContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ContentPartAddedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContentPartAddedEvent {
    public enum Part: Hashable, Sendable, JSON.Coded {
        indirect case responseOutputText(OpenRouter.ResponseOutputText)
        indirect case reasoningTextContent(OpenRouter.ReasoningTextContent)
        indirect case openAiResponsesRefusalContent(OpenRouter.OpenAIResponsesRefusalContent)
        case other(JSON)
    }
}

extension OpenRouter.ContentPartAddedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseContentPartAdded = "response.content_part.added"
    }
}
