public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpServerTool: Hashable, Sendable, JSON.Coded {
        public var serverLabel: String
        public let type: OpenRouter.McpServerTool.TypeValue
        public var allowedTools: OpenRouter.McpServerTool.AllowedTools?
        public var authorization: String?
        public var connectionId: String?
        public var connectorId: String?
        public var headers: [String: String]?
        public var requireApproval: OpenRouter.McpServerTool.RequireApproval?
        public var serverDescription: String?
        public var serverUrl: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            serverLabel: String,
            allowedTools: OpenRouter.McpServerTool.AllowedTools? = nil,
            authorization: String? = nil,
            connectionId: String? = nil,
            connectorId: String? = nil,
            headers: [String: String]? = nil,
            requireApproval: OpenRouter.McpServerTool.RequireApproval? = nil,
            serverDescription: String? = nil,
            serverUrl: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.serverLabel = serverLabel
            self.allowedTools = allowedTools
            self.authorization = authorization
            self.connectionId = connectionId
            self.connectorId = connectorId
            self.headers = headers
            self.requireApproval = requireApproval
            self.serverDescription = serverDescription
            self.serverUrl = serverUrl
            self.additional = additional
            self.type = .mcp
        }

        private init(
            serverLabel: String,
            type: OpenRouter.McpServerTool.TypeValue,
            allowedTools: OpenRouter.McpServerTool.AllowedTools?,
            authorization: String?,
            connectionId: String?,
            connectorId: String?,
            headers: [String: String]?,
            requireApproval: OpenRouter.McpServerTool.RequireApproval?,
            serverDescription: String?,
            serverUrl: String?,
            additional: [String: JSON]
        ) {
            self.serverLabel = serverLabel
            self.type = type
            self.allowedTools = allowedTools
            self.authorization = authorization
            self.connectionId = connectionId
            self.connectorId = connectorId
            self.headers = headers
            self.requireApproval = requireApproval
            self.serverDescription = serverDescription
            self.serverUrl = serverUrl
            self.additional = additional
        }
    }
}

extension OpenRouter.McpServerTool.AllowedTools {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .object(try OpenRouter.McpServerTool.AllowedTools.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .object(let value): try OpenRouter.McpServerTool.AllowedTools.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.McpServerTool.AllowedTools {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var readOnly: Bool?
        public var toolNames: [String]?
        @Rest
        public var additional: [String: JSON]

        public init(readOnly: Bool? = nil, toolNames: [String]? = nil, additional: [String: JSON] = [:]) {
            self.readOnly = readOnly
            self.toolNames = toolNames
            self.additional = additional
        }
    }
}

extension OpenRouter.McpServerTool.RequireApproval.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Always: Hashable, Sendable, JSON.Coded {
        public var readOnly: Bool?
        public var toolNames: [String]?
        @Rest
        public var additional: [String: JSON]

        public init(readOnly: Bool? = nil, toolNames: [String]? = nil, additional: [String: JSON] = [:]) {
            self.readOnly = readOnly
            self.toolNames = toolNames
            self.additional = additional
        }
    }
}

extension OpenRouter.McpServerTool.RequireApproval.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Never: Hashable, Sendable, JSON.Coded {
        public var readOnly: Bool?
        public var toolNames: [String]?
        @Rest
        public var additional: [String: JSON]

        public init(readOnly: Bool? = nil, toolNames: [String]? = nil, additional: [String: JSON] = [:]) {
            self.readOnly = readOnly
            self.toolNames = toolNames
            self.additional = additional
        }
    }
}

extension OpenRouter.McpServerTool.RequireApproval {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("always")].contains(json) { return .always(try String.coder.parse(json: json)) }
                if json.isString && [.string("never")].contains(json) { return .never(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try OpenRouter.McpServerTool.RequireApproval.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try OpenRouter.McpServerTool.RequireApproval.Object.coder.json(value)
                case .always(let value): try String.coder.json(value)
                case .never(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.McpServerTool.RequireApproval {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var always: OpenRouter.McpServerTool.RequireApproval.Object.Always?
        public var never: OpenRouter.McpServerTool.RequireApproval.Object.Never?
        @Rest
        public var additional: [String: JSON]

        public init(always: OpenRouter.McpServerTool.RequireApproval.Object.Always? = nil, never: OpenRouter.McpServerTool.RequireApproval.Object.Never? = nil, additional: [String: JSON] = [:]) {
            self.always = always
            self.never = never
            self.additional = additional
        }
    }
}

extension OpenRouter.McpServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.McpServerTool {
    public enum AllowedTools: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case object(OpenRouter.McpServerTool.AllowedTools.Object)
        case other(JSON)
    }
}

extension OpenRouter.McpServerTool {
    public enum RequireApproval: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenRouter.McpServerTool.RequireApproval.Object)
        indirect case always(String)
        indirect case never(String)
        case other(JSON)
    }
}

extension OpenRouter.McpServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcp
    }
}
