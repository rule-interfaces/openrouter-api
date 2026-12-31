public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpCallItem: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var id: String
        public var name: String
        public var serverLabel: String
        public let type: OpenRouter.McpCallItem.TypeValue
        public var approvalRequestId: String?
        public var error: OpenRouter.McpToolCallError?
        public var output: String?
        public var status: OpenRouter.McpCallItem.Status?

        public init(
            arguments: String,
            id: String,
            name: String,
            serverLabel: String,
            approvalRequestId: String? = nil,
            error: OpenRouter.McpToolCallError? = nil,
            output: String? = nil,
            status: OpenRouter.McpCallItem.Status? = nil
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
            type: OpenRouter.McpCallItem.TypeValue,
            approvalRequestId: String?,
            error: OpenRouter.McpToolCallError?,
            output: String?,
            status: OpenRouter.McpCallItem.Status?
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

extension OpenRouter.McpCallItem.Status {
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

extension OpenRouter.McpCallItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.McpCallItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case calling
        case failed
        case other(String)
    }
}

extension OpenRouter.McpCallItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpCall = "mcp_call"
    }
}
