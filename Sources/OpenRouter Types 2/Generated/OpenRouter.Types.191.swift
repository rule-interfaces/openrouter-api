public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ORAnthropicBashToolResult: Hashable, Sendable, JSON.Coded {
        public var content: JSON
        public var toolUseId: String
        public let type: OpenRouter.ORAnthropicBashToolResult.TypeValue
        public var containerId: String?
        public var files: [OpenRouter.ORAnthropicBashToolResult.Files]?

        public init(content: JSON, toolUseId: String, containerId: String? = nil, files: [OpenRouter.ORAnthropicBashToolResult.Files]? = nil) {
            self.content = content
            self.toolUseId = toolUseId
            self.containerId = containerId
            self.files = files
            self.type = .openrouterBashToolResult
        }

        private init(content: JSON, toolUseId: String, type: OpenRouter.ORAnthropicBashToolResult.TypeValue, containerId: String?, files: [OpenRouter.ORAnthropicBashToolResult.Files]?) {
            self.content = content
            self.toolUseId = toolUseId
            self.type = type
            self.containerId = containerId
            self.files = files
        }
    }
}

extension OpenRouter.ORAnthropicBashToolResult.Files.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ORAnthropicBashToolResult.Files {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerFileCitation = "container_file_citation"
    }
}

extension OpenRouter.ORAnthropicBashToolResult.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ORAnthropicBashToolResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var containerId: String
        public var endIndex: Int64
        public var fileId: String
        public var filename: String
        public var startIndex: Int64
        public let type: OpenRouter.ORAnthropicBashToolResult.Files.TypeValue

        public init(containerId: String, endIndex: Int64, fileId: String, filename: String, startIndex: Int64) {
            self.containerId = containerId
            self.endIndex = endIndex
            self.fileId = fileId
            self.filename = filename
            self.startIndex = startIndex
            self.type = .containerFileCitation
        }

        private init(containerId: String, endIndex: Int64, fileId: String, filename: String, startIndex: Int64, type: OpenRouter.ORAnthropicBashToolResult.Files.TypeValue) {
            self.containerId = containerId
            self.endIndex = endIndex
            self.fileId = fileId
            self.filename = filename
            self.startIndex = startIndex
            self.type = type
        }
    }
}

extension OpenRouter.ORAnthropicBashToolResult {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openrouterBashToolResult = "openrouter_bash_tool_result"
    }
}
