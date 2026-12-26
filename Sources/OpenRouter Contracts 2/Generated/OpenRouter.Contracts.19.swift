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
public import OpenRouter_Types_3

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OptOuts: OptOuts.Interface, Sendable {
        public protocol Interface {
            func list(mappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.ListScimGroupOptOutsResponse
            func delete(
                mappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.Request.DeleteQuery
            ) async throws(OpenRouter.Failure) -> OpenRouter.DeleteScimGroupOptOutResponse
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts: HTTP.Interface {}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails/policies/assignments/scim-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "opt-outs"
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/guardrails/policies/assignments/scim-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "opt-outs"
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.Request.DeleteQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts {
    public enum Request {}
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var userId: String
        public var policyType: OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.Request.DeleteQuery.PolicyType

        public init(userId: String, policyType: OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.Request.DeleteQuery.PolicyType) {
            self.userId = userId
            self.policyType = policyType
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.Request.DeleteQuery.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts.Request.DeleteQuery {
    public enum PolicyType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case budget
        case modelAvailability = "model_availability"
        case moderation
        case rateLimit = "rate_limit"
    }
}
