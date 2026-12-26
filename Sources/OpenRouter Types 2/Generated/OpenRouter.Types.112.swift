public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpApprovalRequestItem: Hashable, Sendable, JSON.Coded {
        public var arguments: String
        public var id: String
        public var name: String
        public var serverLabel: String
        public let type: OpenRouter.McpApprovalRequestItem.TypeValue

        public init(arguments: String, id: String, name: String, serverLabel: String) {
            self.arguments = arguments
            self.id = id
            self.name = name
            self.serverLabel = serverLabel
            self.type = .mcpApprovalRequest
        }

        private init(arguments: String, id: String, name: String, serverLabel: String, type: OpenRouter.McpApprovalRequestItem.TypeValue) {
            self.arguments = arguments
            self.id = id
            self.name = name
            self.serverLabel = serverLabel
            self.type = type
        }
    }
}

extension OpenRouter.McpApprovalRequestItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.McpApprovalRequestItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpApprovalRequest = "mcp_approval_request"
    }
}
