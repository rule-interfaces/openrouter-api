public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionCallItem: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var callId: String
        public var name: String
        public let type: OpenRouter.FunctionCallItem.TypeValue
        public var async: Bool?
        public var id: String?
        public var namespace: String?
        public var status: OpenRouter.FunctionCallItem.Status?
        public var subagentId: String?
        public var subagentItems: [OpenRouter.FunctionCallItem.SubagentItems]?

        public init(
            arguments: String,
            callId: String,
            name: String,
            async: Bool? = nil,
            id: String? = nil,
            namespace: String? = nil,
            status: OpenRouter.FunctionCallItem.Status? = nil,
            subagentId: String? = nil,
            subagentItems: [OpenRouter.FunctionCallItem.SubagentItems]? = nil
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
            type: OpenRouter.FunctionCallItem.TypeValue,
            async: Bool?,
            id: String?,
            namespace: String?,
            status: OpenRouter.FunctionCallItem.Status?,
            subagentId: String?,
            subagentItems: [OpenRouter.FunctionCallItem.SubagentItems]?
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

extension OpenRouter.FunctionCallItem.Status {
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

extension OpenRouter.FunctionCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FunctionCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.FunctionCallItem {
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

extension OpenRouter.FunctionCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCall = "function_call"
    }
}
