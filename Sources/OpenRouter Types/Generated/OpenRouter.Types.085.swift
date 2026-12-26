public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContentPartDoneEvent: Hashable, Sendable, JSON.Coded {
        public var contentIndex: Int64
        public var itemId: String
        public var outputIndex: Int64
        public var part: OpenRouter.ContentPartDoneEvent.Part
        public var sequenceNumber: Int64
        public let type: OpenRouter.ContentPartDoneEvent.TypeValue

        public init(contentIndex: Int64, itemId: String, outputIndex: Int64, part: OpenRouter.ContentPartDoneEvent.Part, sequenceNumber: Int64) {
            self.contentIndex = contentIndex
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.part = part
            self.sequenceNumber = sequenceNumber
            self.type = .responseContentPartDone
        }

        private init(contentIndex: Int64, itemId: String, outputIndex: Int64, part: OpenRouter.ContentPartDoneEvent.Part, sequenceNumber: Int64, type: OpenRouter.ContentPartDoneEvent.TypeValue) {
            self.contentIndex = contentIndex
            self.itemId = itemId
            self.outputIndex = outputIndex
            self.part = part
            self.sequenceNumber = sequenceNumber
            self.type = type
        }
    }
}

extension OpenRouter.ContentPartDoneEvent.Part {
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

extension OpenRouter.ContentPartDoneEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ContentPartDoneEvent {
    public enum Part: Hashable, Sendable, JSON.Coded {
        indirect case responseOutputText(OpenRouter.ResponseOutputText)
        indirect case reasoningTextContent(OpenRouter.ReasoningTextContent)
        indirect case openAiResponsesRefusalContent(OpenRouter.OpenAIResponsesRefusalContent)
        case other(JSON)
    }
}

extension OpenRouter.ContentPartDoneEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case responseContentPartDone = "response.content_part.done"
    }
}
