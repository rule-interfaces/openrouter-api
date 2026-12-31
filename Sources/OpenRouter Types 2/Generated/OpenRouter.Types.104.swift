public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalShellCallItem: Hashable, Sendable, JSON.Coded {
        public var action: OpenRouter.LocalShellCallItem.Action
        public var callId: String
        public var id: String
        public var status: OpenRouter.LocalShellCallItem.Status
        public let type: OpenRouter.LocalShellCallItem.TypeValue

        public init(action: OpenRouter.LocalShellCallItem.Action, callId: String, id: String, status: OpenRouter.LocalShellCallItem.Status) {
            self.action = action
            self.callId = callId
            self.id = id
            self.status = status
            self.type = .localShellCall
        }

        private init(action: OpenRouter.LocalShellCallItem.Action, callId: String, id: String, status: OpenRouter.LocalShellCallItem.Status, type: OpenRouter.LocalShellCallItem.TypeValue) {
            self.action = action
            self.callId = callId
            self.id = id
            self.status = status
            self.type = type
        }
    }
}

extension OpenRouter.LocalShellCallItem.Action.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.LocalShellCallItem.Action {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exec
    }
}

extension OpenRouter.LocalShellCallItem.Status {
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

extension OpenRouter.LocalShellCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.LocalShellCallItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var command: [String]
        public var env: [String: String]
        public let type: OpenRouter.LocalShellCallItem.Action.TypeValue
        public var timeoutMs: Int64?
        public var user: String?
        public var workingDirectory: String?

        public init(command: [String], env: [String: String], timeoutMs: Int64? = nil, user: String? = nil, workingDirectory: String? = nil) {
            self.command = command
            self.env = env
            self.timeoutMs = timeoutMs
            self.user = user
            self.workingDirectory = workingDirectory
            self.type = .exec
        }

        private init(command: [String], env: [String: String], type: OpenRouter.LocalShellCallItem.Action.TypeValue, timeoutMs: Int64?, user: String?, workingDirectory: String?) {
            self.command = command
            self.env = env
            self.type = type
            self.timeoutMs = timeoutMs
            self.user = user
            self.workingDirectory = workingDirectory
        }
    }
}

extension OpenRouter.LocalShellCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.LocalShellCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case localShellCall = "local_shell_call"
    }
}
