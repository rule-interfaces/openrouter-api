public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessagesMcpServer: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: OpenRouter.MessagesMcpServer.TypeValue
        public var authorizationToken: String?
        public var connectionId: String?
        public var toolConfiguration: OpenRouter.MessagesMcpServer.ToolConfiguration?
        public var url: String?

        public init(name: String, authorizationToken: String? = nil, connectionId: String? = nil, toolConfiguration: OpenRouter.MessagesMcpServer.ToolConfiguration? = nil, url: String? = nil) {
            self.name = name
            self.authorizationToken = authorizationToken
            self.connectionId = connectionId
            self.toolConfiguration = toolConfiguration
            self.url = url
            self.type = .url
        }

        private init(
            name: String,
            type: OpenRouter.MessagesMcpServer.TypeValue,
            authorizationToken: String?,
            connectionId: String?,
            toolConfiguration: OpenRouter.MessagesMcpServer.ToolConfiguration?,
            url: String?
        ) {
            self.name = name
            self.type = type
            self.authorizationToken = authorizationToken
            self.connectionId = connectionId
            self.toolConfiguration = toolConfiguration
            self.url = url
        }
    }
}

extension OpenRouter.MessagesMcpServer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.MessagesMcpServer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolConfiguration: Hashable, Sendable, JSON.Coded {
        public var allowedTools: [String]?
        public var enabled: Bool?

        public init(allowedTools: [String]? = nil, enabled: Bool? = nil) {
            self.allowedTools = allowedTools
            self.enabled = enabled
        }
    }
}

extension OpenRouter.MessagesMcpServer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case url
    }
}
