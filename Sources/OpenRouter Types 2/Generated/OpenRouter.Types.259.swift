public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputItemMcpListTools: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var serverLabel: String
        public var tools: [OpenRouter.OutputItemMcpListTools.Tools]
        public let type: OpenRouter.OutputItemMcpListTools.TypeValue
        public var error: String?

        public init(id: String, serverLabel: String, tools: [OpenRouter.OutputItemMcpListTools.Tools], error: String? = nil) {
            self.id = id
            self.serverLabel = serverLabel
            self.tools = tools
            self.error = error
            self.type = .mcpListTools
        }

        private init(id: String, serverLabel: String, tools: [OpenRouter.OutputItemMcpListTools.Tools], type: OpenRouter.OutputItemMcpListTools.TypeValue, error: String?) {
            self.id = id
            self.serverLabel = serverLabel
            self.tools = tools
            self.type = type
            self.error = error
        }
    }
}

extension OpenRouter.OutputItemMcpListTools.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputItemMcpListTools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tools: Hashable, Sendable, JSON.Coded {
        public var inputSchema: JSON
        public var name: String
        public var annotations: JSON?
        public var description: String?

        public init(inputSchema: JSON, name: String, annotations: JSON? = nil, description: String? = nil) {
            self.inputSchema = inputSchema
            self.name = name
            self.annotations = annotations
            self.description = description
        }
    }
}

extension OpenRouter.OutputItemMcpListTools {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpListTools = "mcp_list_tools"
    }
}
