public import Coder
import Form_IETF_RFC_4122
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

extension OpenRouterContracts2.Guardrails.Assignments.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func create(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: OpenRouterContracts2.Guardrails.Assignments.Members.Remove.Request.Create
            ) async throws(OpenRouter.Failure) -> OpenRouter.BulkUnassignMembersResponse
        }
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Members.Remove: HTTP.Interface {}

extension OpenRouterContracts2.Guardrails.Assignments.Members.Remove.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/guardrails"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "assignments/members/remove"
        HTTP.Body.json(OpenRouterContracts2.Guardrails.Assignments.Members.Remove.Request.Create.self)
    }
}

extension OpenRouterContracts2.Guardrails.Assignments.Members.Remove {
    public enum Request {}
}

extension OpenRouterContracts2.Guardrails.Assignments.Members.Remove.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var memberUserIds: [String]

        public init(memberUserIds: [String]) {
            self.memberUserIds = memberUserIds
        }
    }
}
