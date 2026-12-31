import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputWebFetchServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputWebFetchServerToolItem.Status
        public let type: OpenRouter.OutputWebFetchServerToolItem.TypeValue
        public var content: String?
        public var error: String?
        @Named("httpStatus")
        public var httpStatus: Int64?
        public var id: String?
        public var retrievedAt: String?
        public var title: String?
        public var url: String?

        public init(
            status: OpenRouter.OutputWebFetchServerToolItem.Status,
            content: String? = nil,
            error: String? = nil,
            httpStatus: Int64? = nil,
            id: String? = nil,
            retrievedAt: String? = nil,
            title: String? = nil,
            url: String? = nil
        ) {
            self.status = status
            self.content = content
            self.error = error
            self.httpStatus = httpStatus
            self.id = id
            self.retrievedAt = retrievedAt
            self.title = title
            self.url = url
            self.type = .openrouterWebFetch
        }

        private init(
            status: OpenRouter.OutputWebFetchServerToolItem.Status,
            type: OpenRouter.OutputWebFetchServerToolItem.TypeValue,
            content: String?,
            error: String?,
            httpStatus: Int64?,
            id: String?,
            retrievedAt: String?,
            title: String?,
            url: String?
        ) {
            self.status = status
            self.type = type
            self.content = content
            self.error = error
            self.httpStatus = httpStatus
            self.id = id
            self.retrievedAt = retrievedAt
            self.title = title
            self.url = url
        }
    }
}

extension OpenRouter.OutputWebFetchServerToolItem.Status {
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

extension OpenRouter.OutputWebFetchServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputWebFetchServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputWebFetchServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterWebFetch = "openrouter:web_fetch"
    }
}
