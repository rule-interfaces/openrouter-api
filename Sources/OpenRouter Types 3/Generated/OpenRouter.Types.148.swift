public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputShellCallOutputItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var id: String
        public var output: [OpenRouter.ShellCallOutputContent]
        public var status: OpenRouter.OutputShellCallOutputItem.Status
        public let type: OpenRouter.OutputShellCallOutputItem.TypeValue
        public var containerId: String?
        public var error: String?
        public var files: [OpenRouter.OutputShellCallOutputItem.Files]?
        public var maxOutputLength: Int64?

        public init(
            callId: String,
            id: String,
            output: [OpenRouter.ShellCallOutputContent],
            status: OpenRouter.OutputShellCallOutputItem.Status,
            containerId: String? = nil,
            error: String? = nil,
            files: [OpenRouter.OutputShellCallOutputItem.Files]? = nil,
            maxOutputLength: Int64? = nil
        ) {
            self.callId = callId
            self.id = id
            self.output = output
            self.status = status
            self.containerId = containerId
            self.error = error
            self.files = files
            self.maxOutputLength = maxOutputLength
            self.type = .shellCallOutput
        }

        private init(
            callId: String,
            id: String,
            output: [OpenRouter.ShellCallOutputContent],
            status: OpenRouter.OutputShellCallOutputItem.Status,
            type: OpenRouter.OutputShellCallOutputItem.TypeValue,
            containerId: String?,
            error: String?,
            files: [OpenRouter.OutputShellCallOutputItem.Files]?,
            maxOutputLength: Int64?
        ) {
            self.callId = callId
            self.id = id
            self.output = output
            self.status = status
            self.type = type
            self.containerId = containerId
            self.error = error
            self.files = files
            self.maxOutputLength = maxOutputLength
        }
    }
}

extension OpenRouter.OutputShellCallOutputItem.Files.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputShellCallOutputItem.Files {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerFileCitation = "container_file_citation"
    }
}

extension OpenRouter.OutputShellCallOutputItem.Status {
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

extension OpenRouter.OutputShellCallOutputItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputShellCallOutputItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var containerId: String
        public var endIndex: Int64
        public var fileId: String
        public var filename: String
        public var startIndex: Int64
        public let type: OpenRouter.OutputShellCallOutputItem.Files.TypeValue

        public init(containerId: String, endIndex: Int64, fileId: String, filename: String, startIndex: Int64) {
            self.containerId = containerId
            self.endIndex = endIndex
            self.fileId = fileId
            self.filename = filename
            self.startIndex = startIndex
            self.type = .containerFileCitation
        }

        private init(containerId: String, endIndex: Int64, fileId: String, filename: String, startIndex: Int64, type: OpenRouter.OutputShellCallOutputItem.Files.TypeValue) {
            self.containerId = containerId
            self.endIndex = endIndex
            self.fileId = fileId
            self.filename = filename
            self.startIndex = startIndex
            self.type = type
        }
    }
}

extension OpenRouter.OutputShellCallOutputItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputShellCallOutputItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case shellCallOutput = "shell_call_output"
    }
}
