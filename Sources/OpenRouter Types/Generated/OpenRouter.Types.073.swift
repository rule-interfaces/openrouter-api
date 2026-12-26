public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolSearchOutputItem: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var execution: OpenRouter.ToolSearchOutputItem.Execution
        public var tools: [OpenRouter.ToolSearchOutputItem.Tools]
        public let type: OpenRouter.ToolSearchOutputItem.TypeValue
        public var id: String?
        public var status: OpenRouter.ToolSearchOutputItem.Status?

        public init(
            callId: String,
            execution: OpenRouter.ToolSearchOutputItem.Execution,
            tools: [OpenRouter.ToolSearchOutputItem.Tools],
            id: String? = nil,
            status: OpenRouter.ToolSearchOutputItem.Status? = nil
        ) {
            self.callId = callId
            self.execution = execution
            self.tools = tools
            self.id = id
            self.status = status
            self.type = .toolSearchOutput
        }

        private init(
            callId: String,
            execution: OpenRouter.ToolSearchOutputItem.Execution,
            tools: [OpenRouter.ToolSearchOutputItem.Tools],
            type: OpenRouter.ToolSearchOutputItem.TypeValue,
            id: String?,
            status: OpenRouter.ToolSearchOutputItem.Status?
        ) {
            self.callId = callId
            self.execution = execution
            self.tools = tools
            self.type = type
            self.id = id
            self.status = status
        }
    }
}

extension OpenRouter.ToolSearchOutputItem.Execution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "server": .server
            case "client": .client
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .server: "server"
        case .client: "client"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ToolSearchOutputItem.Status {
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

extension OpenRouter.ToolSearchOutputItem.Tools.Function.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ToolSearchOutputItem.Tools.Function.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "programmatic": .programmatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .programmatic: "programmatic"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ToolSearchOutputItem.Tools.Function {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OpenRouter.ToolSearchOutputItem.Tools.Function {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}

extension OpenRouter.ToolSearchOutputItem.Tools {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["execution"] == .string("client") && json["type"] == .string("video_read") { return .videoReadTool(try OpenRouter.VideoReadTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("computer_use_preview") { return .computerUseServerTool(try OpenRouter.ComputerUseServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("namespace") { return .namespaceTool(try OpenRouter.NamespaceTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function") { return .function(try OpenRouter.ToolSearchOutputItem.Tools.Function.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file_search") { return .fileSearchServerTool(try OpenRouter.FileSearchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("code_interpreter") { return .codeInterpreterServerTool(try OpenRouter.CodeInterpreterServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .mcpServerTool(try OpenRouter.McpServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("custom") { return .customTool(try OpenRouter.CustomTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:mcp") { return .mcpServerToolOpenRouter(try OpenRouter.McpServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_preview") { return .previewWebSearchServerTool(try OpenRouter.PreviewWebSearchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_preview_2025_03_11") {
                    return .preview20250311WebSearchServerTool(try OpenRouter.Preview20250311WebSearchServerTool.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("web_search") { return .legacyWebSearchServerTool(try OpenRouter.LegacyWebSearchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search_2025_08_26") { return .webSearchServerTool(try OpenRouter.WebSearchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_generation") { return .imageGenerationServerTool(try OpenRouter.ImageGenerationServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("local_shell") { return .codexLocalShellTool(try OpenRouter.CodexLocalShellTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shell") { return .shellServerTool(try OpenRouter.ShellServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("apply_patch") { return .applyPatchServerTool(try OpenRouter.ApplyPatchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:advisor") { return .advisorServerToolOpenRouter(try OpenRouter.AdvisorServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:subagent") { return .subagentServerToolOpenRouter(try OpenRouter.SubagentServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:datetime") { return .datetimeServerTool(try OpenRouter.DatetimeServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:files") { return .filesServerTool(try OpenRouter.FilesServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:fusion") { return .fusionServerToolOpenRouter(try OpenRouter.FusionServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:image_generation") {
                    return .imageGenerationServerToolOpenRouter(try OpenRouter.ImageGenerationServerToolOpenRouter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("openrouter:experimental__search_models") {
                    return .searchModelsServerToolOpenRouter(try OpenRouter.SearchModelsServerToolOpenRouter.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("openrouter:web_fetch") { return .webFetchServerTool(try OpenRouter.WebFetchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:web_search") { return .webSearchServerToolOpenRouter(try OpenRouter.WebSearchServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:apply_patch") { return .applyPatchServerToolOpenRouter(try OpenRouter.ApplyPatchServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:bash") { return .bashServerTool(try OpenRouter.BashServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:shell") { return .shellServerToolOpenRouter(try OpenRouter.ShellServerToolOpenRouter.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("openrouter:tool_search") { return .toolSearchServerTool(try OpenRouter.ToolSearchServerTool.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clock") { return .clockTool(try OpenRouter.ClockTool.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["type"]) { return .object(try OpenRouter.ToolSearchOutputItem.Tools.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .function(let value): try OpenRouter.ToolSearchOutputItem.Tools.Function.coder.json(value)
                case .previewWebSearchServerTool(let value): try OpenRouter.PreviewWebSearchServerTool.coder.json(value)
                case .preview20250311WebSearchServerTool(let value): try OpenRouter.Preview20250311WebSearchServerTool.coder.json(value)
                case .legacyWebSearchServerTool(let value): try OpenRouter.LegacyWebSearchServerTool.coder.json(value)
                case .webSearchServerTool(let value): try OpenRouter.WebSearchServerTool.coder.json(value)
                case .fileSearchServerTool(let value): try OpenRouter.FileSearchServerTool.coder.json(value)
                case .computerUseServerTool(let value): try OpenRouter.ComputerUseServerTool.coder.json(value)
                case .codeInterpreterServerTool(let value): try OpenRouter.CodeInterpreterServerTool.coder.json(value)
                case .mcpServerTool(let value): try OpenRouter.McpServerTool.coder.json(value)
                case .imageGenerationServerTool(let value): try OpenRouter.ImageGenerationServerTool.coder.json(value)
                case .codexLocalShellTool(let value): try OpenRouter.CodexLocalShellTool.coder.json(value)
                case .shellServerTool(let value): try OpenRouter.ShellServerTool.coder.json(value)
                case .applyPatchServerTool(let value): try OpenRouter.ApplyPatchServerTool.coder.json(value)
                case .customTool(let value): try OpenRouter.CustomTool.coder.json(value)
                case .namespaceTool(let value): try OpenRouter.NamespaceTool.coder.json(value)
                case .advisorServerToolOpenRouter(let value): try OpenRouter.AdvisorServerToolOpenRouter.coder.json(value)
                case .subagentServerToolOpenRouter(let value): try OpenRouter.SubagentServerToolOpenRouter.coder.json(value)
                case .datetimeServerTool(let value): try OpenRouter.DatetimeServerTool.coder.json(value)
                case .filesServerTool(let value): try OpenRouter.FilesServerTool.coder.json(value)
                case .fusionServerToolOpenRouter(let value): try OpenRouter.FusionServerToolOpenRouter.coder.json(value)
                case .imageGenerationServerToolOpenRouter(let value): try OpenRouter.ImageGenerationServerToolOpenRouter.coder.json(value)
                case .searchModelsServerToolOpenRouter(let value): try OpenRouter.SearchModelsServerToolOpenRouter.coder.json(value)
                case .webFetchServerTool(let value): try OpenRouter.WebFetchServerTool.coder.json(value)
                case .webSearchServerToolOpenRouter(let value): try OpenRouter.WebSearchServerToolOpenRouter.coder.json(value)
                case .applyPatchServerToolOpenRouter(let value): try OpenRouter.ApplyPatchServerToolOpenRouter.coder.json(value)
                case .bashServerTool(let value): try OpenRouter.BashServerTool.coder.json(value)
                case .shellServerToolOpenRouter(let value): try OpenRouter.ShellServerToolOpenRouter.coder.json(value)
                case .toolSearchServerTool(let value): try OpenRouter.ToolSearchServerTool.coder.json(value)
                case .object(let value): try OpenRouter.ToolSearchOutputItem.Tools.Object.coder.json(value)
                case .mcpServerToolOpenRouter(let value): try OpenRouter.McpServerToolOpenRouter.coder.json(value)
                case .clockTool(let value): try OpenRouter.ClockTool.coder.json(value)
                case .videoReadTool(let value): try OpenRouter.VideoReadTool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ToolSearchOutputItem.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouter.ToolSearchOutputItem.Tools.Function.TypeValue
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?
        public var allowedCallers: [OpenRouter.ToolSearchOutputItem.Tools.Function.AllowedCallers]?
        public var async: Bool?
        public var deferLoading: Bool?
        public var outputSchema: JSON?

        public init(
            name: String,
            description: String? = nil,
            parameters: JSON? = nil,
            strict: Bool? = nil,
            allowedCallers: [OpenRouter.ToolSearchOutputItem.Tools.Function.AllowedCallers]? = nil,
            async: Bool? = nil,
            deferLoading: Bool? = nil,
            outputSchema: JSON? = nil
        ) {
            self.name = name
            self.description = description
            self.parameters = parameters
            self.strict = strict
            self.allowedCallers = allowedCallers
            self.async = async
            self.deferLoading = deferLoading
            self.outputSchema = outputSchema
            self.type = .function
        }

        private init(
            name: String,
            type: OpenRouter.ToolSearchOutputItem.Tools.Function.TypeValue,
            description: String?,
            parameters: JSON?,
            strict: Bool?,
            allowedCallers: [OpenRouter.ToolSearchOutputItem.Tools.Function.AllowedCallers]?,
            async: Bool?,
            deferLoading: Bool?,
            outputSchema: JSON?
        ) {
            self.name = name
            self.type = type
            self.description = description
            self.parameters = parameters
            self.strict = strict
            self.allowedCallers = allowedCallers
            self.async = async
            self.deferLoading = deferLoading
            self.outputSchema = outputSchema
        }
    }
}

extension OpenRouter.ToolSearchOutputItem.Tools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Rest
        public var additional: [String: JSON]

        public init(type: String, additional: [String: JSON] = [:]) {
            self.type = type
            self.additional = additional
        }
    }
}

extension OpenRouter.ToolSearchOutputItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ToolSearchOutputItem {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case server
        case client
        case other(String)
    }
}

extension OpenRouter.ToolSearchOutputItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenRouter.ToolSearchOutputItem {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case function(OpenRouter.ToolSearchOutputItem.Tools.Function)
        indirect case previewWebSearchServerTool(OpenRouter.PreviewWebSearchServerTool)
        indirect case preview20250311WebSearchServerTool(OpenRouter.Preview20250311WebSearchServerTool)
        indirect case legacyWebSearchServerTool(OpenRouter.LegacyWebSearchServerTool)
        indirect case webSearchServerTool(OpenRouter.WebSearchServerTool)
        indirect case fileSearchServerTool(OpenRouter.FileSearchServerTool)
        indirect case computerUseServerTool(OpenRouter.ComputerUseServerTool)
        indirect case codeInterpreterServerTool(OpenRouter.CodeInterpreterServerTool)
        indirect case mcpServerTool(OpenRouter.McpServerTool)
        indirect case imageGenerationServerTool(OpenRouter.ImageGenerationServerTool)
        indirect case codexLocalShellTool(OpenRouter.CodexLocalShellTool)
        indirect case shellServerTool(OpenRouter.ShellServerTool)
        indirect case applyPatchServerTool(OpenRouter.ApplyPatchServerTool)
        indirect case customTool(OpenRouter.CustomTool)
        indirect case namespaceTool(OpenRouter.NamespaceTool)
        indirect case advisorServerToolOpenRouter(OpenRouter.AdvisorServerToolOpenRouter)
        indirect case subagentServerToolOpenRouter(OpenRouter.SubagentServerToolOpenRouter)
        indirect case datetimeServerTool(OpenRouter.DatetimeServerTool)
        indirect case filesServerTool(OpenRouter.FilesServerTool)
        indirect case fusionServerToolOpenRouter(OpenRouter.FusionServerToolOpenRouter)
        indirect case imageGenerationServerToolOpenRouter(OpenRouter.ImageGenerationServerToolOpenRouter)
        indirect case searchModelsServerToolOpenRouter(OpenRouter.SearchModelsServerToolOpenRouter)
        indirect case webFetchServerTool(OpenRouter.WebFetchServerTool)
        indirect case webSearchServerToolOpenRouter(OpenRouter.WebSearchServerToolOpenRouter)
        indirect case applyPatchServerToolOpenRouter(OpenRouter.ApplyPatchServerToolOpenRouter)
        indirect case bashServerTool(OpenRouter.BashServerTool)
        indirect case shellServerToolOpenRouter(OpenRouter.ShellServerToolOpenRouter)
        indirect case toolSearchServerTool(OpenRouter.ToolSearchServerTool)
        indirect case object(OpenRouter.ToolSearchOutputItem.Tools.Object)
        indirect case mcpServerToolOpenRouter(OpenRouter.McpServerToolOpenRouter)
        indirect case clockTool(OpenRouter.ClockTool)
        indirect case videoReadTool(OpenRouter.VideoReadTool)
        case other(JSON)
    }
}

extension OpenRouter.ToolSearchOutputItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolSearchOutput = "tool_search_output"
    }
}
