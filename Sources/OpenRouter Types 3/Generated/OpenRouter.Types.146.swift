public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputReasoningItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var summary: [OpenRouter.ReasoningSummaryText]
        public let type: OpenRouter.OutputReasoningItem.TypeValue
        public var content: [OpenRouter.ReasoningTextContent]?
        public var encryptedContent: String?
        public var status: OpenRouter.OutputReasoningItem.Status?
        public var signature: String?

        public init(
            id: String,
            summary: [OpenRouter.ReasoningSummaryText],
            content: [OpenRouter.ReasoningTextContent]? = nil,
            encryptedContent: String? = nil,
            status: OpenRouter.OutputReasoningItem.Status? = nil,
            signature: String? = nil
        ) {
            self.id = id
            self.summary = summary
            self.content = content
            self.encryptedContent = encryptedContent
            self.status = status
            self.signature = signature
            self.type = .reasoning
        }

        private init(
            id: String,
            summary: [OpenRouter.ReasoningSummaryText],
            type: OpenRouter.OutputReasoningItem.TypeValue,
            content: [OpenRouter.ReasoningTextContent]?,
            encryptedContent: String?,
            status: OpenRouter.OutputReasoningItem.Status?,
            signature: String?
        ) {
            self.id = id
            self.summary = summary
            self.type = type
            self.content = content
            self.encryptedContent = encryptedContent
            self.status = status
            self.signature = signature
        }
    }
}

extension OpenRouter.OutputReasoningItem.Status {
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

extension OpenRouter.OutputReasoningItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputReasoningItem {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case completed(String)
        indirect case incomplete(String)
        indirect case inProgress(String)
        case other(JSON)
    }
}

extension OpenRouter.OutputReasoningItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoning
    }
}
