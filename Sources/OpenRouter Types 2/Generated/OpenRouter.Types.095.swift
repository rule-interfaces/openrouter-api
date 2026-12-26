public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputFileSearchServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputFileSearchServerToolItem.Status
        public let type: OpenRouter.OutputFileSearchServerToolItem.TypeValue
        public var id: String?
        public var queries: [String]?

        public init(status: OpenRouter.OutputFileSearchServerToolItem.Status, id: String? = nil, queries: [String]? = nil) {
            self.status = status
            self.id = id
            self.queries = queries
            self.type = .openrouterFileSearch
        }

        private init(status: OpenRouter.OutputFileSearchServerToolItem.Status, type: OpenRouter.OutputFileSearchServerToolItem.TypeValue, id: String?, queries: [String]?) {
            self.status = status
            self.type = type
            self.id = id
            self.queries = queries
        }
    }
}

extension OpenRouter.OutputFileSearchServerToolItem.Status {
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

extension OpenRouter.OutputFileSearchServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputFileSearchServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputFileSearchServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterFileSearch = "openrouter:file_search"
    }
}
