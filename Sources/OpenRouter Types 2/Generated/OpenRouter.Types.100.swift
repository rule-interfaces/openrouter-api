public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputSearchModelsServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputSearchModelsServerToolItem.Status
        public let type: OpenRouter.OutputSearchModelsServerToolItem.TypeValue
        public var arguments: String?
        public var error: String?
        public var id: String?
        public var query: String?

        public init(status: OpenRouter.OutputSearchModelsServerToolItem.Status, arguments: String? = nil, error: String? = nil, id: String? = nil, query: String? = nil) {
            self.status = status
            self.arguments = arguments
            self.error = error
            self.id = id
            self.query = query
            self.type = .openrouterExperimentalSearchModels
        }

        private init(
            status: OpenRouter.OutputSearchModelsServerToolItem.Status,
            type: OpenRouter.OutputSearchModelsServerToolItem.TypeValue,
            arguments: String?,
            error: String?,
            id: String?,
            query: String?
        ) {
            self.status = status
            self.type = type
            self.arguments = arguments
            self.error = error
            self.id = id
            self.query = query
        }
    }
}

extension OpenRouter.OutputSearchModelsServerToolItem.Status {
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

extension OpenRouter.OutputSearchModelsServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputSearchModelsServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputSearchModelsServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterExperimentalSearchModels = "openrouter:experimental__search_models"
    }
}
