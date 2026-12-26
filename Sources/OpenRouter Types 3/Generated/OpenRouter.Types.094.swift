public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputWebSearchCallItem: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: OpenRouter.OutputWebSearchCallItem.Status
        public let type: OpenRouter.OutputWebSearchCallItem.TypeValue
        public var action: OpenRouter.OutputWebSearchCallItem.Action?
        @Rest
        public var additional: [String: JSON]

        public init(id: String, status: OpenRouter.OutputWebSearchCallItem.Status, action: OpenRouter.OutputWebSearchCallItem.Action? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.status = status
            self.action = action
            self.additional = additional
            self.type = .webSearchCall
        }

        private init(
            id: String,
            status: OpenRouter.OutputWebSearchCallItem.Status,
            type: OpenRouter.OutputWebSearchCallItem.TypeValue,
            action: OpenRouter.OutputWebSearchCallItem.Action?,
            additional: [String: JSON]
        ) {
            self.id = id
            self.status = status
            self.type = type
            self.action = action
            self.additional = additional
        }
    }
}

extension OpenRouter.OutputWebSearchCallItem.Action.Search.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputWebSearchCallItem.Action.Search {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case search
    }
}

extension OpenRouter.OutputWebSearchCallItem.Action.OpenPage.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputWebSearchCallItem.Action.OpenPage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openPage = "open_page"
    }
}

extension OpenRouter.OutputWebSearchCallItem.Action.FindInPage.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputWebSearchCallItem.Action.FindInPage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case findInPage = "find_in_page"
    }
}

extension OpenRouter.OutputWebSearchCallItem.Action {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("find_in_page") { return .findInPage(try OpenRouter.OutputWebSearchCallItem.Action.FindInPage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("search") { return .search(try OpenRouter.OutputWebSearchCallItem.Action.Search.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("open_page") { return .openPage(try OpenRouter.OutputWebSearchCallItem.Action.OpenPage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .search(let value): try OpenRouter.OutputWebSearchCallItem.Action.Search.coder.json(value)
                case .openPage(let value): try OpenRouter.OutputWebSearchCallItem.Action.OpenPage.coder.json(value)
                case .findInPage(let value): try OpenRouter.OutputWebSearchCallItem.Action.FindInPage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OutputWebSearchCallItem.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Search: Hashable, Sendable, JSON.Coded {
        public var query: String
        public let type: OpenRouter.OutputWebSearchCallItem.Action.Search.TypeValue
        public var queries: [String]?
        public var sources: [OpenRouter.WebSearchSource]?

        public init(query: String, queries: [String]? = nil, sources: [OpenRouter.WebSearchSource]? = nil) {
            self.query = query
            self.queries = queries
            self.sources = sources
            self.type = .search
        }

        private init(query: String, type: OpenRouter.OutputWebSearchCallItem.Action.Search.TypeValue, queries: [String]?, sources: [OpenRouter.WebSearchSource]?) {
            self.query = query
            self.type = type
            self.queries = queries
            self.sources = sources
        }
    }
}

extension OpenRouter.OutputWebSearchCallItem.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenPage: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.OutputWebSearchCallItem.Action.OpenPage.TypeValue
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
            self.type = .openPage
        }

        private init(type: OpenRouter.OutputWebSearchCallItem.Action.OpenPage.TypeValue, url: String?) {
            self.type = type
            self.url = url
        }
    }
}

extension OpenRouter.OutputWebSearchCallItem.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindInPage: Hashable, Sendable, JSON.Coded {
        public var pattern: String
        public let type: OpenRouter.OutputWebSearchCallItem.Action.FindInPage.TypeValue
        public var url: String

        public init(pattern: String, url: String) {
            self.pattern = pattern
            self.url = url
            self.type = .findInPage
        }

        private init(pattern: String, type: OpenRouter.OutputWebSearchCallItem.Action.FindInPage.TypeValue, url: String) {
            self.pattern = pattern
            self.type = type
            self.url = url
        }
    }
}

extension OpenRouter.OutputWebSearchCallItem.Status {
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

extension OpenRouter.OutputWebSearchCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputWebSearchCallItem {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case search(OpenRouter.OutputWebSearchCallItem.Action.Search)
        indirect case openPage(OpenRouter.OutputWebSearchCallItem.Action.OpenPage)
        indirect case findInPage(OpenRouter.OutputWebSearchCallItem.Action.FindInPage)
        case other(JSON)
    }
}

extension OpenRouter.OutputWebSearchCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case searching
        case inProgress
        case failed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputWebSearchCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchCall = "web_search_call"
    }
}
