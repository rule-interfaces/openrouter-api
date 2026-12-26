public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouterContracts2.Guardrails.Assignments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var remove: OpenRouterContracts2.Guardrails.Assignments.Members.Remove { get }
            func list(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: OpenRouterContracts2.Guardrails.Assignments.Members.Request.ListIdQuery
            ) async throws(OpenRouter.Failure) -> OpenRouter.ListMemberAssignmentsResponse
            func create(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: OpenRouterContracts2.Guardrails.Assignments.Members.Request.Create
            ) async throws(OpenRouter.Failure) -> OpenRouter.BulkAssignMembersResponse
            func list(_ query: OpenRouterContracts2.Guardrails.Assignments.Members.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListMemberAssignmentsResponse
        }
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Members: HTTP.Interface {}

extension OpenRouterContracts2.Guardrails.Assignments.Members.ListId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "assignments/members"
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Assignments.Members.Request.ListIdQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/guardrails"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "assignments/members"
        HTTP.Body.json(OpenRouterContracts2.Guardrails.Assignments.Members.Request.Create.self)
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Members.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails/assignments/members"
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Assignments.Members.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Members {
    public enum Request {}
}

extension OpenRouterContracts2.Guardrails.Assignments.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListIdQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var memberUserIds: [String]

        public init(memberUserIds: [String]) {
            self.memberUserIds = memberUserIds
        }
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(offset: Int64? = nil, limit: Int64? = nil, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.offset = offset
            self.limit = limit
            self.workspaceId = workspaceId
        }
    }
}
