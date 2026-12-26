public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputSubagentServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputSubagentServerToolItem.Status
        public let type: OpenRouter.OutputSubagentServerToolItem.TypeValue
        public var callId: String?
        public var error: String?
        public var id: String?
        public var instanceName: String?
        public var model: String?
        public var name: String?
        public var outcome: String?
        public var taskDescription: String?
        public var taskName: String?

        public init(
            status: OpenRouter.OutputSubagentServerToolItem.Status,
            callId: String? = nil,
            error: String? = nil,
            id: String? = nil,
            instanceName: String? = nil,
            model: String? = nil,
            name: String? = nil,
            outcome: String? = nil,
            taskDescription: String? = nil,
            taskName: String? = nil
        ) {
            self.status = status
            self.callId = callId
            self.error = error
            self.id = id
            self.instanceName = instanceName
            self.model = model
            self.name = name
            self.outcome = outcome
            self.taskDescription = taskDescription
            self.taskName = taskName
            self.type = .openrouterSubagent
        }

        private init(
            status: OpenRouter.OutputSubagentServerToolItem.Status,
            type: OpenRouter.OutputSubagentServerToolItem.TypeValue,
            callId: String?,
            error: String?,
            id: String?,
            instanceName: String?,
            model: String?,
            name: String?,
            outcome: String?,
            taskDescription: String?,
            taskName: String?
        ) {
            self.status = status
            self.type = type
            self.callId = callId
            self.error = error
            self.id = id
            self.instanceName = instanceName
            self.model = model
            self.name = name
            self.outcome = outcome
            self.taskDescription = taskDescription
            self.taskName = taskName
        }
    }
}

extension OpenRouter.OutputSubagentServerToolItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputSubagentServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputSubagentServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputSubagentServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterSubagent = "openrouter:subagent"
    }
}
