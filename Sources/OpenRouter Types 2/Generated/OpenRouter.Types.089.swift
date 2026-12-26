public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputFileSearchCallItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var queries: [String]
        public var status: OpenRouter.OutputFileSearchCallItem.Status
        public let type: OpenRouter.OutputFileSearchCallItem.TypeValue

        public init(id: String, queries: [String], status: OpenRouter.OutputFileSearchCallItem.Status) {
            self.id = id
            self.queries = queries
            self.status = status
            self.type = .fileSearchCall
        }

        private init(id: String, queries: [String], status: OpenRouter.OutputFileSearchCallItem.Status, type: OpenRouter.OutputFileSearchCallItem.TypeValue) {
            self.id = id
            self.queries = queries
            self.status = status
            self.type = type
        }
    }
}

extension OpenRouter.OutputFileSearchCallItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "searching": .searching
            case "in_progress": .inProgress
            case "failed": .failed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .searching: "searching"
        case .inProgress: "in_progress"
        case .failed: "failed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputFileSearchCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputFileSearchCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case searching
        case inProgress
        case failed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputFileSearchCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearchCall = "file_search_call"
    }
}
