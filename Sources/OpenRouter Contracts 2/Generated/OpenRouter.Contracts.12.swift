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
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            var remove: OpenRouterContracts2.Guardrails.Assignments.Keys.Remove { get }
            func list(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: OpenRouterContracts2.Guardrails.Assignments.Keys.Request.ListIdQuery
            ) async throws(OpenRouter.Failure) -> OpenRouter.ListKeyAssignmentsResponse
            func create(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: OpenRouterContracts2.Guardrails.Assignments.Keys.Request.Create
            ) async throws(OpenRouter.Failure) -> OpenRouter.BulkAssignKeysResponse
            func list(_ query: OpenRouterContracts2.Guardrails.Assignments.Keys.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListKeyAssignmentsResponse
        }
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Keys: HTTP.Interface {}

extension OpenRouterContracts2.Guardrails.Assignments.Keys.ListId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "assignments/keys"
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Assignments.Keys.Request.ListIdQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/guardrails"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "assignments/keys"
        HTTP.Body.json(OpenRouterContracts2.Guardrails.Assignments.Keys.Request.Create.self)
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Keys.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails/assignments/keys"
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Assignments.Keys.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Keys {
    public enum Request {}
}

extension OpenRouterContracts2.Guardrails.Assignments.Keys.Request {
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

extension OpenRouterContracts2.Guardrails.Assignments.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var keyHashes: [String]

        public init(keyHashes: [String]) {
            self.keyHashes = keyHashes
        }
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Keys.Request {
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
