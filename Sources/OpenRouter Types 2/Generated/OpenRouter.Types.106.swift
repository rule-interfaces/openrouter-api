public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShellCallItem: Hashable, Sendable, JSON.Coded {
        public var action: OpenRouter.ShellCallItem.Action
        public var callId: String
        public let type: OpenRouter.ShellCallItem.TypeValue
        public var arguments: String?
        public var environment: JSON?
        public var id: String?
        public var status: OpenRouter.ShellCallItem.Status?

        public init(action: OpenRouter.ShellCallItem.Action, callId: String, arguments: String? = nil, environment: JSON? = nil, id: String? = nil, status: OpenRouter.ShellCallItem.Status? = nil) {
            self.action = action
            self.callId = callId
            self.arguments = arguments
            self.environment = environment
            self.id = id
            self.status = status
            self.type = .shellCall
        }

        private init(
            action: OpenRouter.ShellCallItem.Action,
            callId: String,
            type: OpenRouter.ShellCallItem.TypeValue,
            arguments: String?,
            environment: JSON?,
            id: String?,
            status: OpenRouter.ShellCallItem.Status?
        ) {
            self.action = action
            self.callId = callId
            self.type = type
            self.arguments = arguments
            self.environment = environment
            self.id = id
            self.status = status
        }
    }
}

extension OpenRouter.ShellCallItem.Status {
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

extension OpenRouter.ShellCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ShellCallItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var commands: [String]
        public var maxOutputLength: Int64?
        public var timeoutMs: Int64?

        public init(commands: [String], maxOutputLength: Int64? = nil, timeoutMs: Int64? = nil) {
            self.commands = commands
            self.maxOutputLength = maxOutputLength
            self.timeoutMs = timeoutMs
        }
    }
}

extension OpenRouter.ShellCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.ShellCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCall = "shell_call"
    }
}
