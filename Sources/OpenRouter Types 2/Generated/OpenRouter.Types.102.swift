public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputMemoryServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputMemoryServerToolItem.Status
        public let type: OpenRouter.OutputMemoryServerToolItem.TypeValue
        public var action: OpenRouter.OutputMemoryServerToolItem.Action?
        public var id: String?
        public var key: String?
        public var value: JSON?

        public init(status: OpenRouter.OutputMemoryServerToolItem.Status, action: OpenRouter.OutputMemoryServerToolItem.Action? = nil, id: String? = nil, key: String? = nil, value: JSON? = nil) {
            self.status = status
            self.action = action
            self.id = id
            self.key = key
            self.value = value
            self.type = .openrouterMemory
        }

        private init(
            status: OpenRouter.OutputMemoryServerToolItem.Status,
            type: OpenRouter.OutputMemoryServerToolItem.TypeValue,
            action: OpenRouter.OutputMemoryServerToolItem.Action?,
            id: String?,
            key: String?,
            value: JSON?
        ) {
            self.status = status
            self.type = type
            self.action = action
            self.id = id
            self.key = key
            self.value = value
        }
    }
}

extension OpenRouter.OutputMemoryServerToolItem.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read": .read
            case "write": .write
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .read: "read"
        case .write: "write"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputMemoryServerToolItem.Status {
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

extension OpenRouter.OutputMemoryServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputMemoryServerToolItem {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case write
        case delete
        case other(String)
    }
}

extension OpenRouter.OutputMemoryServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputMemoryServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterMemory = "openrouter:memory"
    }
}
