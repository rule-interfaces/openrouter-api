public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalShellCallOutputItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var output: String
        public let type: OpenRouter.LocalShellCallOutputItem.TypeValue
        public var status: OpenRouter.LocalShellCallOutputItem.Status?

        public init(id: String, output: String, status: OpenRouter.LocalShellCallOutputItem.Status? = nil) {
            self.id = id
            self.output = output
            self.status = status
            self.type = .localShellCallOutput
        }

        private init(id: String, output: String, type: OpenRouter.LocalShellCallOutputItem.TypeValue, status: OpenRouter.LocalShellCallOutputItem.Status?) {
            self.id = id
            self.output = output
            self.type = type
            self.status = status
        }
    }
}

extension OpenRouter.LocalShellCallOutputItem.Status {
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

extension OpenRouter.LocalShellCallOutputItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.LocalShellCallOutputItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.LocalShellCallOutputItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case localShellCallOutput = "local_shell_call_output"
    }
}
