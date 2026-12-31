public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputFunctionCallItem: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var callId: String
        public var name: String
        public let type: OpenRouter.OutputFunctionCallItem.TypeValue
        public var async: Bool?
        public var id: String?
        public var namespace: String?
        public var status: OpenRouter.OutputFunctionCallItem.Status?
        public var subagentId: String?
        public var subagentItems: [OpenRouter.OutputFunctionCallItem.SubagentItems]?

        public init(
            arguments: String,
            callId: String,
            name: String,
            async: Bool? = nil,
            id: String? = nil,
            namespace: String? = nil,
            status: OpenRouter.OutputFunctionCallItem.Status? = nil,
            subagentId: String? = nil,
            subagentItems: [OpenRouter.OutputFunctionCallItem.SubagentItems]? = nil
        ) {
            self.arguments = arguments
            self.callId = callId
            self.name = name
            self.async = async
            self.id = id
            self.namespace = namespace
            self.status = status
            self.subagentId = subagentId
            self.subagentItems = subagentItems
            self.type = .functionCall
        }

        private init(
            arguments: String,
            callId: String,
            name: String,
            type: OpenRouter.OutputFunctionCallItem.TypeValue,
            async: Bool?,
            id: String?,
            namespace: String?,
            status: OpenRouter.OutputFunctionCallItem.Status?,
            subagentId: String?,
            subagentItems: [OpenRouter.OutputFunctionCallItem.SubagentItems]?
        ) {
            self.arguments = arguments
            self.callId = callId
            self.name = name
            self.type = type
            self.async = async
            self.id = id
            self.namespace = namespace
            self.status = status
            self.subagentId = subagentId
            self.subagentItems = subagentItems
        }
    }
}

extension OpenRouter.OutputFunctionCallItem.Status {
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

extension OpenRouter.OutputFunctionCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputFunctionCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case completed(String)
        indirect case incomplete(String)
        indirect case inProgress(String)
        case other(JSON)
    }
}

extension OpenRouter.OutputFunctionCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}

extension OpenRouter.OutputFunctionCallItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubagentItems: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Rest
        public var additional: [String: JSON]

        public init(type: String, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}
