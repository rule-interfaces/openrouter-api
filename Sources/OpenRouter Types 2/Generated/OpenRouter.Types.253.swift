import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputItemToolSearchCall: Hashable, Sendable, JSON.Coded {
        public var callId: String
        @Absent(OpenRouter.OutputItemToolSearchCall.Execution.client)
        public let execution: OpenRouter.OutputItemToolSearchCall.Execution
        public let type: OpenRouter.OutputItemToolSearchCall.TypeValue
        public var arguments: JSON?
        public var id: String?
        public var status: OpenRouter.OutputItemToolSearchCall.Status?

        public init(callId: String, arguments: JSON? = nil, id: String? = nil, status: OpenRouter.OutputItemToolSearchCall.Status? = nil) {
            self.callId = callId
            self.arguments = arguments
            self.id = id
            self.status = status
            self.execution = .client
            self.type = .toolSearchCall
        }

        private init(
            callId: String,
            execution: OpenRouter.OutputItemToolSearchCall.Execution,
            type: OpenRouter.OutputItemToolSearchCall.TypeValue,
            arguments: JSON?,
            id: String?,
            status: OpenRouter.OutputItemToolSearchCall.Status?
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

extension OpenRouter.OutputItemToolSearchCall.Execution {
    public var description: String { rawValue }
}

extension OpenRouter.OutputItemToolSearchCall.Status {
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

extension OpenRouter.OutputItemToolSearchCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputItemToolSearchCall {
    public enum Execution: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}

extension OpenRouter.OutputItemToolSearchCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputItemToolSearchCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchCall = "tool_search_call"
    }
}
