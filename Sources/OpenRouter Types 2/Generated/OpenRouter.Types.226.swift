public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputCustomToolCallItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var input: String
        public var name: String
        public let type: OpenRouter.OutputCustomToolCallItem.TypeValue
        public var async: Bool?
        public var id: String?
        public var namespace: String?
        public var status: OpenRouter.OutputCustomToolCallItem.Status?

        public init(callId: String, input: String, name: String, async: Bool? = nil, id: String? = nil, namespace: String? = nil, status: OpenRouter.OutputCustomToolCallItem.Status? = nil) {
            self.callId = callId
            self.input = input
            self.name = name
            self.async = async
            self.id = id
            self.namespace = namespace
            self.status = status
            self.type = .customToolCall
        }

        private init(
            callId: String,
            input: String,
            name: String,
            type: OpenRouter.OutputCustomToolCallItem.TypeValue,
            async: Bool?,
            id: String?,
            namespace: String?,
            status: OpenRouter.OutputCustomToolCallItem.Status?
        ) {
            self.callId = callId
            self.input = input
            self.name = name
            self.type = type
            self.async = async
            self.id = id
            self.namespace = namespace
            self.status = status
        }
    }
}

extension OpenRouter.OutputCustomToolCallItem.Status {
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

extension OpenRouter.OutputCustomToolCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputCustomToolCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputCustomToolCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCall = "custom_tool_call"
    }
}
