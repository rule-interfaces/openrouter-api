public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputShellCallItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var id: String
        public var status: OpenRouter.OutputShellCallItem.Status
        public let type: OpenRouter.OutputShellCallItem.TypeValue
        public var action: OpenRouter.OutputShellCallItem.Action?
        public var arguments: String?

        public init(callId: String, id: String, status: OpenRouter.OutputShellCallItem.Status, action: OpenRouter.OutputShellCallItem.Action? = nil, arguments: String? = nil) {
            self.callId = callId
            self.id = id
            self.status = status
            self.action = action
            self.arguments = arguments
            self.type = .shellCall
        }

        private init(
            callId: String,
            id: String,
            status: OpenRouter.OutputShellCallItem.Status,
            type: OpenRouter.OutputShellCallItem.TypeValue,
            action: OpenRouter.OutputShellCallItem.Action?,
            arguments: String?
        ) {
            self.callId = callId
            self.id = id
            self.status = status
            self.type = type
            self.action = action
            self.arguments = arguments
        }
    }
}

extension OpenRouter.OutputShellCallItem.Status {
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

extension OpenRouter.OutputShellCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputShellCallItem {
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

extension OpenRouter.OutputShellCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputShellCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCall = "shell_call"
    }
}
