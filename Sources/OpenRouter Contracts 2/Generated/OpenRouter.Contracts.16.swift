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
import JSON
import JSON_IETF_RFC_9562
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts2.Guardrails.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Account: Account.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts2.Guardrails.Policies.Account.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListAccountGuardrailPoliciesResponse
            func create(_ request: OpenRouter.AccountGuardrailPolicyRequest) async throws(OpenRouter.Failure) -> OpenRouter.AccountGuardrailPolicyResponse
            func replace(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: OpenRouter.AccountGuardrailPolicyRequest) async throws(OpenRouter.Failure) -> OpenRouter.AccountGuardrailPolicyResponse
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.DeleteGuardrailPolicyResponse
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Account: HTTP.Interface {}

extension OpenRouterContracts2.Guardrails.Policies.Account.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails/policies/account"
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Policies.Account.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Account.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/guardrails/policies/account"
        HTTP.Body.json(OpenRouter.AccountGuardrailPolicyRequest.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Account.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/guardrails/policies/account"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(OpenRouter.AccountGuardrailPolicyRequest.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Account.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/guardrails/policies/account"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Account {
    public enum Request {}
}

extension OpenRouterContracts2.Guardrails.Policies.Account.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}
