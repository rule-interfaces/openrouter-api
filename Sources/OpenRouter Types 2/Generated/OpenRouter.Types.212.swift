public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputToolSearchCallItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let execution: OpenRouter.OutputToolSearchCallItem.Execution
        public var status: OpenRouter.OutputToolSearchCallItem.Status
        public let type: OpenRouter.OutputToolSearchCallItem.TypeValue
        public var arguments: JSON?
        public var id: String?

        public init(callId: String, status: OpenRouter.OutputToolSearchCallItem.Status, arguments: JSON? = nil, id: String? = nil) {
            self.callId = callId
            self.status = status
            self.arguments = arguments
            self.id = id
            self.execution = .client
            self.type = .toolSearchCall
        }

        private init(
            callId: String,
            execution: OpenRouter.OutputToolSearchCallItem.Execution,
            status: OpenRouter.OutputToolSearchCallItem.Status,
            type: OpenRouter.OutputToolSearchCallItem.TypeValue,
            arguments: JSON?,
            id: String?
        ) {
            self.callId = callId
            self.execution = execution
            self.status = status
            self.type = type
            self.arguments = arguments
            self.id = id
        }
    }
}

extension OpenRouter.OutputToolSearchCallItem.Execution {
    public var description: String { rawValue }
}

extension OpenRouter.OutputToolSearchCallItem.Status {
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

extension OpenRouter.OutputToolSearchCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputToolSearchCallItem {
    public enum Execution: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}

extension OpenRouter.OutputToolSearchCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputToolSearchCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchCall = "tool_search_call"
    }
}
