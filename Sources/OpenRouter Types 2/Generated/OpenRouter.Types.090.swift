import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputCodeInterpreterServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputCodeInterpreterServerToolItem.Status
        public let type: OpenRouter.OutputCodeInterpreterServerToolItem.TypeValue
        public var code: String?
        @Named("exitCode")
        public var exitCode: Int64?
        public var id: String?
        public var language: String?
        public var stderr: String?
        public var stdout: String?

        public init(
            status: OpenRouter.OutputCodeInterpreterServerToolItem.Status,
            code: String? = nil,
            exitCode: Int64? = nil,
            id: String? = nil,
            language: String? = nil,
            stderr: String? = nil,
            stdout: String? = nil
        ) {
            self.status = status
            self.code = code
            self.exitCode = exitCode
            self.id = id
            self.language = language
            self.stderr = stderr
            self.stdout = stdout
            self.type = .openrouterCodeInterpreter
        }

        private init(
            status: OpenRouter.OutputCodeInterpreterServerToolItem.Status,
            type: OpenRouter.OutputCodeInterpreterServerToolItem.TypeValue,
            code: String?,
            exitCode: Int64?,
            id: String?,
            language: String?,
            stderr: String?,
            stdout: String?
        ) {
            self.status = status
            self.type = type
            self.code = code
            self.exitCode = exitCode
            self.id = id
            self.language = language
            self.stderr = stderr
            self.stdout = stdout
        }
    }
}

extension OpenRouter.OutputCodeInterpreterServerToolItem.Status {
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

extension OpenRouter.OutputCodeInterpreterServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputCodeInterpreterServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputCodeInterpreterServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterCodeInterpreter = "openrouter:code_interpreter"
    }
}
