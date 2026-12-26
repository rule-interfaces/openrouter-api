public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpApprovalResponseItem: Hashable, Sendable, JSON.Coded {
        public var approvalRequestId: String
        public var approve: Bool
        public let type: OpenRouter.McpApprovalResponseItem.TypeValue
        public var id: String?
        public var reason: String?

        public init(approvalRequestId: String, approve: Bool, id: String? = nil, reason: String? = nil) {
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.id = id
            self.reason = reason
            self.type = .mcpApprovalResponse
        }

        private init(approvalRequestId: String, approve: Bool, type: OpenRouter.McpApprovalResponseItem.TypeValue, id: String?, reason: String?) {
            self.approvalRequestId = approvalRequestId
            self.approve = approve
            self.type = type
            self.id = id
            self.reason = reason
        }
    }
}

extension OpenRouter.McpApprovalResponseItem.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.McpApprovalResponseItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpApprovalResponse = "mcp_approval_response"
    }
}
