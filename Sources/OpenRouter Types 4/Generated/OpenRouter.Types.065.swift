public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesToolAdditionBlock: Hashable, Sendable, JSON.Coded {
        public var tool: OpenRouter.MessagesToolAdditionBlock.Tool
        public let type: OpenRouter.MessagesToolAdditionBlock.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?

        public init(tool: OpenRouter.MessagesToolAdditionBlock.Tool, cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil) {
            self.tool = tool
            self.cacheControl = cacheControl
            self.type = .toolAddition
        }

        private init(tool: OpenRouter.MessagesToolAdditionBlock.Tool, type: OpenRouter.MessagesToolAdditionBlock.TypeValue, cacheControl: OpenRouter.AnthropicCacheControlDirective?) {
            self.tool = tool
            self.type = type
            self.cacheControl = cacheControl
        }
    }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool.ToolReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool.ToolReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolReference = "tool_reference"
    }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool.McpToolReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool.McpToolReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolReference = "mcp_tool_reference"
    }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool.McpToolsetReference.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool.McpToolsetReference {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolsetReference = "mcp_toolset_reference"
    }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool.ToolDefinition.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool.ToolDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolDefinition = "tool_definition"
    }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp_tool_reference") { return .mcpToolReference(try OpenRouter.MessagesToolAdditionBlock.Tool.McpToolReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("tool_reference") { return .toolReference(try OpenRouter.MessagesToolAdditionBlock.Tool.ToolReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_toolset_reference") {
                    return .mcpToolsetReference(try OpenRouter.MessagesToolAdditionBlock.Tool.McpToolsetReference.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("tool_definition") { return .toolDefinition(try OpenRouter.MessagesToolAdditionBlock.Tool.ToolDefinition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toolReference(let value): try OpenRouter.MessagesToolAdditionBlock.Tool.ToolReference.coder.json(value)
                case .mcpToolReference(let value): try OpenRouter.MessagesToolAdditionBlock.Tool.McpToolReference.coder.json(value)
                case .mcpToolsetReference(let value): try OpenRouter.MessagesToolAdditionBlock.Tool.McpToolsetReference.coder.json(value)
                case .toolDefinition(let value): try OpenRouter.MessagesToolAdditionBlock.Tool.ToolDefinition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolReference: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouter.MessagesToolAdditionBlock.Tool.ToolReference.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .toolReference
        }

        private init(name: String, type: OpenRouter.MessagesToolAdditionBlock.Tool.ToolReference.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpToolReference: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var serverName: String
        public let type: OpenRouter.MessagesToolAdditionBlock.Tool.McpToolReference.TypeValue

        public init(name: String, serverName: String) {
            self.name = name
            self.serverName = serverName
            self.type = .mcpToolReference
        }

        private init(name: String, serverName: String, type: OpenRouter.MessagesToolAdditionBlock.Tool.McpToolReference.TypeValue) {
            self.name = name
            self.serverName = serverName
            self.type = type
        }
    }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpToolsetReference: Hashable, Sendable, JSON.Coded {
        public var serverName: String
        public let type: OpenRouter.MessagesToolAdditionBlock.Tool.McpToolsetReference.TypeValue

        public init(serverName: String) {
            self.serverName = serverName
            self.type = .mcpToolsetReference
        }

        private init(serverName: String, type: OpenRouter.MessagesToolAdditionBlock.Tool.McpToolsetReference.TypeValue) {
            self.serverName = serverName
            self.type = type
        }
    }
}

extension OpenRouter.MessagesToolAdditionBlock.Tool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolDefinition: Hashable, Sendable, JSON.Coded {
        public var definition: OpenRouter.AnthropicToolUnion
        public let type: OpenRouter.MessagesToolAdditionBlock.Tool.ToolDefinition.TypeValue

        public init(definition: OpenRouter.AnthropicToolUnion) {
            self.definition = definition
            self.type = .toolDefinition
        }

        private init(definition: OpenRouter.AnthropicToolUnion, type: OpenRouter.MessagesToolAdditionBlock.Tool.ToolDefinition.TypeValue) {
            self.definition = definition
            self.type = type
        }
    }
}

extension OpenRouter.MessagesToolAdditionBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesToolAdditionBlock {
    public enum Tool: Hashable, Sendable, JSON.Coded {
        indirect case toolReference(OpenRouter.MessagesToolAdditionBlock.Tool.ToolReference)
        indirect case mcpToolReference(OpenRouter.MessagesToolAdditionBlock.Tool.McpToolReference)
        indirect case mcpToolsetReference(OpenRouter.MessagesToolAdditionBlock.Tool.McpToolsetReference)
        indirect case toolDefinition(OpenRouter.MessagesToolAdditionBlock.Tool.ToolDefinition)
        case other(JSON)
    }
}

extension OpenRouter.MessagesToolAdditionBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case toolAddition = "tool_addition"
    }
}
