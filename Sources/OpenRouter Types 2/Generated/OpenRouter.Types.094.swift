import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputBashServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputBashServerToolItem.Status
        public let type: OpenRouter.OutputBashServerToolItem.TypeValue
        public var arguments: String?
        public var callId: String?
        public var command: String?
        public var containerId: String?
        public var error: String?
        @Named("exitCode")
        public var exitCode: Int64?
        public var files: [OpenRouter.OutputBashServerToolItem.Files]?
        public var id: String?
        public var stderr: String?
        public var stdout: String?

        public init(
            status: OpenRouter.OutputBashServerToolItem.Status,
            arguments: String? = nil,
            callId: String? = nil,
            command: String? = nil,
            containerId: String? = nil,
            error: String? = nil,
            exitCode: Int64? = nil,
            files: [OpenRouter.OutputBashServerToolItem.Files]? = nil,
            id: String? = nil,
            stderr: String? = nil,
            stdout: String? = nil
        ) {
            self.status = status
            self.arguments = arguments
            self.callId = callId
            self.command = command
            self.containerId = containerId
            self.error = error
            self.exitCode = exitCode
            self.files = files
            self.id = id
            self.stderr = stderr
            self.stdout = stdout
            self.type = .openrouterBash
        }

        private init(
            status: OpenRouter.OutputBashServerToolItem.Status,
            type: OpenRouter.OutputBashServerToolItem.TypeValue,
            arguments: String?,
            callId: String?,
            command: String?,
            containerId: String?,
            error: String?,
            exitCode: Int64?,
            files: [OpenRouter.OutputBashServerToolItem.Files]?,
            id: String?,
            stderr: String?,
            stdout: String?
        ) {
            self.status = status
            self.type = type
            self.arguments = arguments
            self.callId = callId
            self.command = command
            self.containerId = containerId
            self.error = error
            self.exitCode = exitCode
            self.files = files
            self.id = id
            self.stderr = stderr
            self.stdout = stdout
        }
    }
}

extension OpenRouter.OutputBashServerToolItem.Files.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputBashServerToolItem.Files {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerFileCitation = "container_file_citation"
    }
}

extension OpenRouter.OutputBashServerToolItem.Status {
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

extension OpenRouter.OutputBashServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputBashServerToolItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var containerId: String
        public var endIndex: Int64
        public var fileId: String
        public var filename: String
        public var startIndex: Int64
        public let type: OpenRouter.OutputBashServerToolItem.Files.TypeValue

        public init(containerId: String, endIndex: Int64, fileId: String, filename: String, startIndex: Int64) {
            self.containerId = containerId
            self.endIndex = endIndex
            self.fileId = fileId
            self.filename = filename
            self.startIndex = startIndex
            self.type = .containerFileCitation
        }

        private init(containerId: String, endIndex: Int64, fileId: String, filename: String, startIndex: Int64, type: OpenRouter.OutputBashServerToolItem.Files.TypeValue) {
            self.containerId = containerId
            self.endIndex = endIndex
            self.fileId = fileId
            self.filename = filename
            self.startIndex = startIndex
            self.type = type
        }
    }
}

extension OpenRouter.OutputBashServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputBashServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterBash = "openrouter:bash"
    }
}
