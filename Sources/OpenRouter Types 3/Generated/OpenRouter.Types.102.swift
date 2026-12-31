public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShellCallOutputItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var output: [OpenRouter.ShellCallOutputContent]
        public let type: OpenRouter.ShellCallOutputItem.TypeValue
        public var containerId: String?
        public var error: String?
        public var files: [OpenRouter.ShellCallOutputItem.Files]?
        public var id: String?
        public var maxOutputLength: Int64?
        public var status: OpenRouter.ShellCallOutputItem.Status?

        public init(
            callId: String,
            output: [OpenRouter.ShellCallOutputContent],
            containerId: String? = nil,
            error: String? = nil,
            files: [OpenRouter.ShellCallOutputItem.Files]? = nil,
            id: String? = nil,
            maxOutputLength: Int64? = nil,
            status: OpenRouter.ShellCallOutputItem.Status? = nil
        ) {
            self.callId = callId
            self.output = output
            self.containerId = containerId
            self.error = error
            self.files = files
            self.id = id
            self.maxOutputLength = maxOutputLength
            self.status = status
            self.type = .shellCallOutput
        }

        private init(
            callId: String,
            output: [OpenRouter.ShellCallOutputContent],
            type: OpenRouter.ShellCallOutputItem.TypeValue,
            containerId: String?,
            error: String?,
            files: [OpenRouter.ShellCallOutputItem.Files]?,
            id: String?,
            maxOutputLength: Int64?,
            status: OpenRouter.ShellCallOutputItem.Status?
        ) {
            self.callId = callId
            self.output = output
            self.type = type
            self.containerId = containerId
            self.error = error
            self.files = files
            self.id = id
            self.maxOutputLength = maxOutputLength
            self.status = status
        }
    }
}

extension OpenRouter.ShellCallOutputItem.Files.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ShellCallOutputItem.Files {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerFileCitation = "container_file_citation"
    }
}

extension OpenRouter.ShellCallOutputItem.Status {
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

extension OpenRouter.ShellCallOutputItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ShellCallOutputItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var containerId: String
        public var endIndex: Int64
        public var fileId: String
        public var filename: String
        public var startIndex: Int64
        public let type: OpenRouter.ShellCallOutputItem.Files.TypeValue

        public init(containerId: String, endIndex: Int64, fileId: String, filename: String, startIndex: Int64) {
            self.containerId = containerId
            self.endIndex = endIndex
            self.fileId = fileId
            self.filename = filename
            self.startIndex = startIndex
            self.type = .containerFileCitation
        }

        private init(containerId: String, endIndex: Int64, fileId: String, filename: String, startIndex: Int64, type: OpenRouter.ShellCallOutputItem.Files.TypeValue) {
            self.containerId = containerId
            self.endIndex = endIndex
            self.fileId = fileId
            self.filename = filename
            self.startIndex = startIndex
            self.type = type
        }
    }
}

extension OpenRouter.ShellCallOutputItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.ShellCallOutputItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCallOutput = "shell_call_output"
    }
}
