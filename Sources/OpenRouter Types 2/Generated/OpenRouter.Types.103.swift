public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputFilesServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputFilesServerToolItem.Status
        public let type: OpenRouter.OutputFilesServerToolItem.TypeValue
        public var arguments: String?
        public var callId: String?
        public var error: String?
        public var fileId: String?
        public var filename: String?
        public var id: String?
        public var operation: String?
        public var result: String?

        public init(
            status: OpenRouter.OutputFilesServerToolItem.Status,
            arguments: String? = nil,
            callId: String? = nil,
            error: String? = nil,
            fileId: String? = nil,
            filename: String? = nil,
            id: String? = nil,
            operation: String? = nil,
            result: String? = nil
        ) {
            self.status = status
            self.arguments = arguments
            self.callId = callId
            self.error = error
            self.fileId = fileId
            self.filename = filename
            self.id = id
            self.operation = operation
            self.result = result
            self.type = .openrouterFiles
        }

        private init(
            status: OpenRouter.OutputFilesServerToolItem.Status,
            type: OpenRouter.OutputFilesServerToolItem.TypeValue,
            arguments: String?,
            callId: String?,
            error: String?,
            fileId: String?,
            filename: String?,
            id: String?,
            operation: String?,
            result: String?
        ) {
            self.status = status
            self.type = type
            self.arguments = arguments
            self.callId = callId
            self.error = error
            self.fileId = fileId
            self.filename = filename
            self.id = id
            self.operation = operation
            self.result = result
        }
    }
}

extension OpenRouter.OutputFilesServerToolItem.Status {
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

extension OpenRouter.OutputFilesServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputFilesServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputFilesServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterFiles = "openrouter:files"
    }
}
