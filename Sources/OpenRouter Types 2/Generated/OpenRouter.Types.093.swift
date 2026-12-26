public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputWebSearchServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputWebSearchServerToolItem.Status
        public let type: OpenRouter.OutputWebSearchServerToolItem.TypeValue
        public var action: OpenRouter.OutputWebSearchServerToolItem.Action?
        public var error: String?
        public var id: String?

        public init(status: OpenRouter.OutputWebSearchServerToolItem.Status, action: OpenRouter.OutputWebSearchServerToolItem.Action? = nil, error: String? = nil, id: String? = nil) {
            self.status = status
            self.action = action
            self.error = error
            self.id = id
            self.type = .openrouterWebSearch
        }

        private init(
            status: OpenRouter.OutputWebSearchServerToolItem.Status,
            type: OpenRouter.OutputWebSearchServerToolItem.TypeValue,
            action: OpenRouter.OutputWebSearchServerToolItem.Action?,
            error: String?,
            id: String?
        ) {
            self.status = status
            self.type = type
            self.action = action
            self.error = error
            self.id = id
        }
    }
}

extension OpenRouter.OutputWebSearchServerToolItem.Action.Sources.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputWebSearchServerToolItem.Action.Sources {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}

extension OpenRouter.OutputWebSearchServerToolItem.Action.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputWebSearchServerToolItem.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.OutputWebSearchServerToolItem.Action.Sources.TypeValue
        public var url: String

        public init(url: String) {
            self.url = url
            self.type = .url
        }

        private init(type: OpenRouter.OutputWebSearchServerToolItem.Action.Sources.TypeValue, url: String) {
            self.type = type
            self.url = url
        }
    }
}

extension OpenRouter.OutputWebSearchServerToolItem.Action {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case search
    }
}

extension OpenRouter.OutputWebSearchServerToolItem.Status {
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

extension OpenRouter.OutputWebSearchServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputWebSearchServerToolItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var query: String
        public let type: OpenRouter.OutputWebSearchServerToolItem.Action.TypeValue
        public var sources: [OpenRouter.OutputWebSearchServerToolItem.Action.Sources]?

        public init(query: String, sources: [OpenRouter.OutputWebSearchServerToolItem.Action.Sources]? = nil) {
            self.query = query
            self.sources = sources
            self.type = .search
        }

        private init(query: String, type: OpenRouter.OutputWebSearchServerToolItem.Action.TypeValue, sources: [OpenRouter.OutputWebSearchServerToolItem.Action.Sources]?) {
            self.query = query
            self.type = type
            self.sources = sources
        }
    }
}

extension OpenRouter.OutputWebSearchServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputWebSearchServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterWebSearch = "openrouter:web_search"
    }
}
