public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputComputerCallItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var pendingSafetyChecks: [OpenRouter.OutputComputerCallItem.PendingSafetyChecks]
        public var status: OpenRouter.OutputComputerCallItem.Status
        public let type: OpenRouter.OutputComputerCallItem.TypeValue
        public var action: JSON?
        public var id: String?

        public init(
            callId: String,
            pendingSafetyChecks: [OpenRouter.OutputComputerCallItem.PendingSafetyChecks],
            status: OpenRouter.OutputComputerCallItem.Status,
            action: JSON? = nil,
            id: String? = nil
        ) {
            self.callId = callId
            self.pendingSafetyChecks = pendingSafetyChecks
            self.status = status
            self.action = action
            self.id = id
            self.type = .computerCall
        }

        private init(
            callId: String,
            pendingSafetyChecks: [OpenRouter.OutputComputerCallItem.PendingSafetyChecks],
            status: OpenRouter.OutputComputerCallItem.Status,
            type: OpenRouter.OutputComputerCallItem.TypeValue,
            action: JSON?,
            id: String?
        ) {
            self.callId = callId
            self.pendingSafetyChecks = pendingSafetyChecks
            self.status = status
            self.type = type
            self.action = action
            self.id = id
        }
    }
}

extension OpenRouter.OutputComputerCallItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "incomplete": .incomplete
            case "in_progress": .inProgress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .inProgress: "in_progress"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputComputerCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputComputerCallItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PendingSafetyChecks: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var id: String
        public var message: String

        public init(code: String, id: String, message: String) {
            self.code = code
            self.id = id
            self.message = message
        }
    }
}

extension OpenRouter.OutputComputerCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case incomplete
        case inProgress
        case other(String)
    }
}

extension OpenRouter.OutputComputerCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerCall = "computer_call"
    }
}
