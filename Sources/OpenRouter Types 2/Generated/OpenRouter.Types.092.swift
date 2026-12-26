public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputDatetimeItem: Hashable, Sendable, JSON.Coded {
        public var datetime: String
        public var status: OpenRouter.OutputDatetimeItem.Status
        public var timezone: String
        public let type: OpenRouter.OutputDatetimeItem.TypeValue
        public var error: String?
        public var id: String?

        public init(datetime: String, status: OpenRouter.OutputDatetimeItem.Status, timezone: String, error: String? = nil, id: String? = nil) {
            self.datetime = datetime
            self.status = status
            self.timezone = timezone
            self.error = error
            self.id = id
            self.type = .openrouterDatetime
        }

        private init(datetime: String, status: OpenRouter.OutputDatetimeItem.Status, timezone: String, type: OpenRouter.OutputDatetimeItem.TypeValue, error: String?, id: String?) {
            self.datetime = datetime
            self.status = status
            self.timezone = timezone
            self.type = type
            self.error = error
            self.id = id
        }
    }
}

extension OpenRouter.OutputDatetimeItem.Status {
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

extension OpenRouter.OutputDatetimeItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputDatetimeItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputDatetimeItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterDatetime = "openrouter:datetime"
    }
}
