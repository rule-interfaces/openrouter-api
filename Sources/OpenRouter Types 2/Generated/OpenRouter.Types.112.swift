public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchCallItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var execution: OpenRouter.ToolSearchCallItem.Execution
        public let type: OpenRouter.ToolSearchCallItem.TypeValue
        public var arguments: JSON?
        public var id: String?
        public var status: OpenRouter.ToolSearchCallItem.Status?

        public init(callId: String, execution: OpenRouter.ToolSearchCallItem.Execution, arguments: JSON? = nil, id: String? = nil, status: OpenRouter.ToolSearchCallItem.Status? = nil) {
            self.callId = callId
            self.execution = execution
            self.arguments = arguments
            self.id = id
            self.status = status
            self.type = .toolSearchCall
        }

        private init(
            callId: String,
            execution: OpenRouter.ToolSearchCallItem.Execution,
            type: OpenRouter.ToolSearchCallItem.TypeValue,
            arguments: JSON?,
            id: String?,
            status: OpenRouter.ToolSearchCallItem.Status?
        ) {
            self.callId = callId
            self.execution = execution
            self.type = type
            self.arguments = arguments
            self.id = id
            self.status = status
        }
    }
}

extension OpenRouter.ToolSearchCallItem.Execution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server": .server
            case "client": .client
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .server: "server"
        case .client: "client"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ToolSearchCallItem.Status {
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

extension OpenRouter.ToolSearchCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ToolSearchCallItem {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}

extension OpenRouter.ToolSearchCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.ToolSearchCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchCall = "tool_search_call"
    }
}
