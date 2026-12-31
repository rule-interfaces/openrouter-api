import Coder_Macros
public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputTextEditorServerToolItem: Hashable, Sendable, JSON.Coded {
        public var status: OpenRouter.OutputTextEditorServerToolItem.Status
        public let type: OpenRouter.OutputTextEditorServerToolItem.TypeValue
        public var command: OpenRouter.OutputTextEditorServerToolItem.Command?
        @Named("filePath")
        public var filePath: String?
        public var id: String?

        public init(status: OpenRouter.OutputTextEditorServerToolItem.Status, command: OpenRouter.OutputTextEditorServerToolItem.Command? = nil, filePath: String? = nil, id: String? = nil) {
            self.status = status
            self.command = command
            self.filePath = filePath
            self.id = id
            self.type = .openrouterTextEditor
        }

        private init(
            status: OpenRouter.OutputTextEditorServerToolItem.Status,
            type: OpenRouter.OutputTextEditorServerToolItem.TypeValue,
            command: OpenRouter.OutputTextEditorServerToolItem.Command?,
            filePath: String?,
            id: String?
        ) {
            self.status = status
            self.type = type
            self.command = command
            self.filePath = filePath
            self.id = id
        }
    }
}

extension OpenRouter.OutputTextEditorServerToolItem.Command {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "view": .view
            case "create": .create
            case "str_replace": .strReplace
            case "insert": .insert
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .view: "view"
        case .create: "create"
        case .strReplace: "str_replace"
        case .insert: "insert"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputTextEditorServerToolItem.Status {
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

extension OpenRouter.OutputTextEditorServerToolItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputTextEditorServerToolItem {
    public enum Command: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case view
        case create
        case strReplace
        case insert
        case other(String)
    }
}

extension OpenRouter.OutputTextEditorServerToolItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.OutputTextEditorServerToolItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterTextEditor = "openrouter:text_editor"
    }
}
