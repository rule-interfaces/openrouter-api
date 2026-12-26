public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIResponseFunctionToolCall: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var callId: String
        public var name: String
        public let type: OpenRouter.OpenAIResponseFunctionToolCall.TypeValue
        public var async: Bool?
        public var id: String?
        public var namespace: String?
        public var status: OpenRouter.OpenAIResponseFunctionToolCall.Status?
        public var subagentId: String?
        public var subagentItems: [OpenRouter.OpenAIResponseFunctionToolCall.SubagentItems]?

        public init(
            arguments: String,
            callId: String,
            name: String,
            async: Bool? = nil,
            id: String? = nil,
            namespace: String? = nil,
            status: OpenRouter.OpenAIResponseFunctionToolCall.Status? = nil,
            subagentId: String? = nil,
            subagentItems: [OpenRouter.OpenAIResponseFunctionToolCall.SubagentItems]? = nil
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
            type: OpenRouter.OpenAIResponseFunctionToolCall.TypeValue,
            async: Bool?,
            id: String?,
            namespace: String?,
            status: OpenRouter.OpenAIResponseFunctionToolCall.Status?,
            subagentId: String?,
            subagentItems: [OpenRouter.OpenAIResponseFunctionToolCall.SubagentItems]?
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

extension OpenRouter.OpenAIResponseFunctionToolCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OpenAIResponseFunctionToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OpenAIResponseFunctionToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OpenAIResponseFunctionToolCall {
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

extension OpenRouter.OpenAIResponseFunctionToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}
