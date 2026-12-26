public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputShellServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputShellServerToolItem.Status
        public let type: OpenRouter.OutputShellServerToolItem.TypeValue
        public var action: OpenRouter.OutputShellServerToolItem.Action?
        public var arguments: String?
        public var callId: String?
        public var containerId: String?
        public var error: String?
        public var files: [OpenRouter.OutputShellServerToolItem.Files]?
        public var id: String?
        public var output: [OpenRouter.ShellCallOutputContent]?

        public init(
            status: OpenRouter.OutputShellServerToolItem.Status,
            action: OpenRouter.OutputShellServerToolItem.Action? = nil,
            arguments: String? = nil,
            callId: String? = nil,
            containerId: String? = nil,
            error: String? = nil,
            files: [OpenRouter.OutputShellServerToolItem.Files]? = nil,
            id: String? = nil,
            output: [OpenRouter.ShellCallOutputContent]? = nil
        ) {
            self.status = status
            self.action = action
            self.arguments = arguments
            self.callId = callId
            self.containerId = containerId
            self.error = error
            self.files = files
            self.id = id
            self.output = output
            self.type = .openrouterShell
        }

        private init(
            status: OpenRouter.OutputShellServerToolItem.Status,
            type: OpenRouter.OutputShellServerToolItem.TypeValue,
            action: OpenRouter.OutputShellServerToolItem.Action?,
            arguments: String?,
            callId: String?,
            containerId: String?,
            error: String?,
            files: [OpenRouter.OutputShellServerToolItem.Files]?,
            id: String?,
            output: [OpenRouter.ShellCallOutputContent]?
        ) {
            self.status = status
            self.type = type
            self.action = action
            self.arguments = arguments
            self.callId = callId
            self.containerId = containerId
            self.error = error
            self.files = files
            self.id = id
            self.output = output
        }
    }
}

extension OpenRouter.OutputShellServerToolItem.Files.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputShellServerToolItem.Files {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerFileCitation = "container_file_citation"
    }
}

extension OpenRouter.OutputShellServerToolItem.Status {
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

extension OpenRouter.OutputShellServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputShellServerToolItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var commands: [String]
        public var maxOutputLength: Int64?
        public var timeoutMs: Int64?

        public init(commands: [String], maxOutputLength: Int64? = nil, timeoutMs: Int64? = nil) {
            self.commands = commands
            self.maxOutputLength = maxOutputLength
            self.timeoutMs = timeoutMs
        }
    }
}

extension OpenRouter.OutputShellServerToolItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var containerId: String
        public var endIndex: Int64
        public var fileId: String
        public var filename: String
        public var startIndex: Int64
        public let type: OpenRouter.OutputShellServerToolItem.Files.TypeValue

        public init(containerId: String, endIndex: Int64, fileId: String, filename: String, startIndex: Int64) {
            self.containerId = containerId
            self.endIndex = endIndex
            self.fileId = fileId
            self.filename = filename
            self.startIndex = startIndex
            self.type = .containerFileCitation
        }

        private init(containerId: String, endIndex: Int64, fileId: String, filename: String, startIndex: Int64, type: OpenRouter.OutputShellServerToolItem.Files.TypeValue) {
            self.containerId = containerId
            self.endIndex = endIndex
            self.fileId = fileId
            self.filename = filename
            self.startIndex = startIndex
            self.type = type
        }
    }
}

extension OpenRouter.OutputShellServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputShellServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterShell = "openrouter:shell"
    }
}
