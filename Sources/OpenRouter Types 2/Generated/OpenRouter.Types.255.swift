public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputItemFunctionCall: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var callId: String
        public var name: String
        public let type: OpenRouter.OutputItemFunctionCall.TypeValue
        public var async: Bool?
        public var id: String?
        public var namespace: String?
        public var status: OpenRouter.OutputItemFunctionCall.Status?

        public init(arguments: String, callId: String, name: String, async: Bool? = nil, id: String? = nil, namespace: String? = nil, status: OpenRouter.OutputItemFunctionCall.Status? = nil) {
            self.arguments = arguments
            self.callId = callId
            self.name = name
            self.async = async
            self.id = id
            self.namespace = namespace
            self.status = status
            self.type = .functionCall
        }

        private init(
            arguments: String,
            callId: String,
            name: String,
            type: OpenRouter.OutputItemFunctionCall.TypeValue,
            async: Bool?,
            id: String?,
            namespace: String?,
            status: OpenRouter.OutputItemFunctionCall.Status?
        ) {
            self.arguments = arguments
            self.callId = callId
            self.name = name
            self.type = type
            self.async = async
            self.id = id
            self.namespace = namespace
            self.status = status
        }
    }
}

extension OpenRouter.OutputItemFunctionCall.Status {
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

extension OpenRouter.OutputItemFunctionCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputItemFunctionCall {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case completed(String)
        indirect case incomplete(String)
        indirect case inProgress(String)
        case other(JSON)
    }
}

extension OpenRouter.OutputItemFunctionCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}
