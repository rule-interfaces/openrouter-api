public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputToolSearchServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputToolSearchServerToolItem.Status
        public let type: OpenRouter.OutputToolSearchServerToolItem.TypeValue
        public var arguments: String?
        public var callId: String?
        public var catalogChanges: String?
        public var catalogIndex: String?
        public var catalogIndexNote: Bool?
        public var error: String?
        public var format: String?
        public var hint: String?
        public var id: String?
        public var matches: [OpenRouter.OutputToolSearchServerToolItem.Matches]?
        public var query: String?
        public var sources: [String: [String]]?
        public var turnCallIds: [String]?

        public init(
            status: OpenRouter.OutputToolSearchServerToolItem.Status,
            arguments: String? = nil,
            callId: String? = nil,
            catalogChanges: String? = nil,
            catalogIndex: String? = nil,
            catalogIndexNote: Bool? = nil,
            error: String? = nil,
            format: String? = nil,
            hint: String? = nil,
            id: String? = nil,
            matches: [OpenRouter.OutputToolSearchServerToolItem.Matches]? = nil,
            query: String? = nil,
            sources: [String: [String]]? = nil,
            turnCallIds: [String]? = nil
        ) {
            self.status = status
            self.arguments = arguments
            self.callId = callId
            self.catalogChanges = catalogChanges
            self.catalogIndex = catalogIndex
            self.catalogIndexNote = catalogIndexNote
            self.error = error
            self.format = format
            self.hint = hint
            self.id = id
            self.matches = matches
            self.query = query
            self.sources = sources
            self.turnCallIds = turnCallIds
            self.type = .openrouterToolSearch
        }

        private init(
            status: OpenRouter.OutputToolSearchServerToolItem.Status,
            type: OpenRouter.OutputToolSearchServerToolItem.TypeValue,
            arguments: String?,
            callId: String?,
            catalogChanges: String?,
            catalogIndex: String?,
            catalogIndexNote: Bool?,
            error: String?,
            format: String?,
            hint: String?,
            id: String?,
            matches: [OpenRouter.OutputToolSearchServerToolItem.Matches]?,
            query: String?,
            sources: [String: [String]]?,
            turnCallIds: [String]?
        ) {
            self.status = status
            self.type = type
            self.arguments = arguments
            self.callId = callId
            self.catalogChanges = catalogChanges
            self.catalogIndex = catalogIndex
            self.catalogIndexNote = catalogIndexNote
            self.error = error
            self.format = format
            self.hint = hint
            self.id = id
            self.matches = matches
            self.query = query
            self.sources = sources
            self.turnCallIds = turnCallIds
        }
    }
}

extension OpenRouter.OutputToolSearchServerToolItem.Status {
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

extension OpenRouter.OutputToolSearchServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputToolSearchServerToolItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matches: Hashable, Sendable, JSON.Coded {
        public var definition: JSON
        public var schemaDigest: String
        public var toolId: String

        public init(definition: JSON, schemaDigest: String, toolId: String) {
            self.definition = definition
            self.schemaDigest = schemaDigest
            self.toolId = toolId
        }
    }
}

extension OpenRouter.OutputToolSearchServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputToolSearchServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterToolSearch = "openrouter:tool_search"
    }
}
