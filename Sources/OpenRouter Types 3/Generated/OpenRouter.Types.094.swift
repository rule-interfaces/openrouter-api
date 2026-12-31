public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesToolRemovalBlock: Hashable, Sendable, JSON.Coded {
        public var tool: OpenRouter.MessagesToolRemovalBlock.Tool
        public let type: OpenRouter.MessagesToolRemovalBlock.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?

        public init(tool: OpenRouter.MessagesToolRemovalBlock.Tool, cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil) {
            self.tool = tool
            self.cacheControl = cacheControl
            self.type = .toolRemoval
        }

        private init(tool: OpenRouter.MessagesToolRemovalBlock.Tool, type: OpenRouter.MessagesToolRemovalBlock.TypeValue, cacheControl: OpenRouter.AnthropicCacheControlDirective?) {
            self.tool = tool
            self.type = type
            self.cacheControl = cacheControl
        }
    }
}

extension OpenRouter.MessagesToolRemovalBlock.Tool.ToolReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesToolRemovalBlock.Tool.ToolReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolReference = "tool_reference"
    }
}

extension OpenRouter.MessagesToolRemovalBlock.Tool.McpToolReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesToolRemovalBlock.Tool.McpToolReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolReference = "mcp_tool_reference"
    }
}

extension OpenRouter.MessagesToolRemovalBlock.Tool.McpToolsetReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesToolRemovalBlock.Tool.McpToolsetReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolsetReference = "mcp_toolset_reference"
    }
}

extension OpenRouter.MessagesToolRemovalBlock.Tool {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp_tool_reference") { return .mcpToolReference(try OpenRouter.MessagesToolRemovalBlock.Tool.McpToolReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_reference") { return .toolReference(try OpenRouter.MessagesToolRemovalBlock.Tool.ToolReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_toolset_reference") {
                    return .mcpToolsetReference(try OpenRouter.MessagesToolRemovalBlock.Tool.McpToolsetReference.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolReference(let value): try OpenRouter.MessagesToolRemovalBlock.Tool.ToolReference.coder.json(value)
                case .mcpToolReference(let value): try OpenRouter.MessagesToolRemovalBlock.Tool.McpToolReference.coder.json(value)
                case .mcpToolsetReference(let value): try OpenRouter.MessagesToolRemovalBlock.Tool.McpToolsetReference.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.MessagesToolRemovalBlock.Tool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolReference: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouter.MessagesToolRemovalBlock.Tool.ToolReference.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .toolReference
        }

        private init(name: String, type: OpenRouter.MessagesToolRemovalBlock.Tool.ToolReference.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension OpenRouter.MessagesToolRemovalBlock.Tool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpToolReference: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var serverName: String
        public let type: OpenRouter.MessagesToolRemovalBlock.Tool.McpToolReference.TypeValue

        public init(name: String, serverName: String) {
            self.name = name
            self.serverName = serverName
            self.type = .mcpToolReference
        }

        private init(name: String, serverName: String, type: OpenRouter.MessagesToolRemovalBlock.Tool.McpToolReference.TypeValue) {
            self.name = name
            self.serverName = serverName
            self.type = type
        }
    }
}

extension OpenRouter.MessagesToolRemovalBlock.Tool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpToolsetReference: Hashable, Sendable, JSON.Coded {
        public var serverName: String
        public let type: OpenRouter.MessagesToolRemovalBlock.Tool.McpToolsetReference.TypeValue

        public init(serverName: String) {
            self.serverName = serverName
            self.type = .mcpToolsetReference
        }

        private init(serverName: String, type: OpenRouter.MessagesToolRemovalBlock.Tool.McpToolsetReference.TypeValue) {
            self.serverName = serverName
            self.type = type
        }
    }
}

extension OpenRouter.MessagesToolRemovalBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesToolRemovalBlock {
    public enum Tool: Hashable, Sendable, JSON.Coded {
        indirect case toolReference(OpenRouter.MessagesToolRemovalBlock.Tool.ToolReference)
        indirect case mcpToolReference(OpenRouter.MessagesToolRemovalBlock.Tool.McpToolReference)
        indirect case mcpToolsetReference(OpenRouter.MessagesToolRemovalBlock.Tool.McpToolsetReference)
        case other(JSON)
    }
}

extension OpenRouter.MessagesToolRemovalBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolRemoval = "tool_removal"
    }
}
