public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutputItemMcpCall: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var id: String
        public var name: String
        public var serverLabel: String
        public let type: OpenRouter.OutputItemMcpCall.TypeValue
        public var approvalRequestId: String?
        public var error: OpenRouter.OutputItemMcpCall.Error?
        public var output: String?
        public var status: OpenRouter.OutputItemMcpCall.Status?

        public init(
            arguments: String,
            id: String,
            name: String,
            serverLabel: String,
            approvalRequestId: String? = nil,
            error: OpenRouter.OutputItemMcpCall.Error? = nil,
            output: String? = nil,
            status: OpenRouter.OutputItemMcpCall.Status? = nil
        ) {
            self.arguments = arguments
            self.id = id
            self.name = name
            self.serverLabel = serverLabel
            self.approvalRequestId = approvalRequestId
            self.error = error
            self.output = output
            self.status = status
            self.type = .mcpCall
        }

        private init(
            arguments: String,
            id: String,
            name: String,
            serverLabel: String,
            type: OpenRouter.OutputItemMcpCall.TypeValue,
            approvalRequestId: String?,
            error: OpenRouter.OutputItemMcpCall.Error?,
            output: String?,
            status: OpenRouter.OutputItemMcpCall.Status?
        ) {
            self.arguments = arguments
            self.id = id
            self.name = name
            self.serverLabel = serverLabel
            self.type = type
            self.approvalRequestId = approvalRequestId
            self.error = error
            self.output = output
            self.status = status
        }
    }
}

extension OpenRouter.OutputItemMcpCall.Error.McpProtocolError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputItemMcpCall.Error.McpProtocolError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpProtocolError = "mcp_protocol_error"
    }
}

extension OpenRouter.OutputItemMcpCall.Error.McpToolExecutionError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputItemMcpCall.Error.McpToolExecutionError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpToolExecutionError = "mcp_tool_execution_error"
    }
}

extension OpenRouter.OutputItemMcpCall.Error.HttpError.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputItemMcpCall.Error.HttpError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case httpError = "http_error"
    }
}

extension OpenRouter.OutputItemMcpCall.Error {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp_protocol_error") { return .mcpProtocolError(try OpenRouter.OutputItemMcpCall.Error.McpProtocolError.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("http_error") { return .httpError(try OpenRouter.OutputItemMcpCall.Error.HttpError.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp_tool_execution_error") {
                    return .mcpToolExecutionError(try OpenRouter.OutputItemMcpCall.Error.McpToolExecutionError.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .mcpProtocolError(let value): try OpenRouter.OutputItemMcpCall.Error.McpProtocolError.coder.json(value)
                case .mcpToolExecutionError(let value): try OpenRouter.OutputItemMcpCall.Error.McpToolExecutionError.coder.json(value)
                case .httpError(let value): try OpenRouter.OutputItemMcpCall.Error.HttpError.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.OutputItemMcpCall.Error {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpProtocolError: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public let type: OpenRouter.OutputItemMcpCall.Error.McpProtocolError.TypeValue

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
            self.type = .mcpProtocolError
        }

        private init(code: Int64, message: String, type: OpenRouter.OutputItemMcpCall.Error.McpProtocolError.TypeValue) {
            self.code = code
            self.message = message
            self.type = type
        }
    }
}

extension OpenRouter.OutputItemMcpCall.Error {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpToolExecutionError: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.OutputItemMcpCall.Error.McpToolExecutionError.TypeValue
        public var content: JSON?

        public init(content: JSON? = nil) {
            self.content = content
            self.type = .mcpToolExecutionError
        }

        private init(type: OpenRouter.OutputItemMcpCall.Error.McpToolExecutionError.TypeValue, content: JSON?) {
            self.type = type
            self.content = content
        }
    }
}

extension OpenRouter.OutputItemMcpCall.Error {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpError: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public let type: OpenRouter.OutputItemMcpCall.Error.HttpError.TypeValue

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
            self.type = .httpError
        }

        private init(code: Int64, message: String, type: OpenRouter.OutputItemMcpCall.Error.HttpError.TypeValue) {
            self.code = code
            self.message = message
            self.type = type
        }
    }
}

extension OpenRouter.OutputItemMcpCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            case "calling": .calling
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
        case .calling: "calling"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenRouter.OutputItemMcpCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.OutputItemMcpCall {
    public enum Error: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case mcpProtocolError(OpenRouter.OutputItemMcpCall.Error.McpProtocolError)
        indirect case mcpToolExecutionError(OpenRouter.OutputItemMcpCall.Error.McpToolExecutionError)
        indirect case httpError(OpenRouter.OutputItemMcpCall.Error.HttpError)
        case other(JSON)
    }
}

extension OpenRouter.OutputItemMcpCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case calling
        case failed
        case other(String)
    }
}

extension OpenRouter.OutputItemMcpCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpCall = "mcp_call"
    }
}
