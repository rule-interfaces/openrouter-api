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
public import OpenRouter_Types_3

extension OpenRouterContracts2.Guardrails.Policies.Assignments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScimGroups: ScimGroups.Interface, Sendable {
        public protocol Interface {
            var optOuts: OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.OptOuts { get }
            func list() async throws(OpenRouter.Failure) -> OpenRouter.ListScimGroupPolicyAssignmentsResponse
            func get(mappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.ScimGroupPolicyAssignmentResponse
            func update(
                mappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.Request.Update
            ) async throws(OpenRouter.Failure) -> OpenRouter.ScimGroupPolicyAssignmentResponse
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups: HTTP.Interface {}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails/policies/assignments/scim-groups"
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails/policies/assignments/scim-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/guardrails/policies/assignments/scim-groups"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.Request.Update.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups {
    public enum Request {}
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var budget: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var modelAvailability: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var moderation: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var rateLimit: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            budget: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            modelAvailability: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            moderation: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            rateLimit: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.budget = budget
            self.modelAvailability = modelAvailability
            self.moderation = moderation
            self.rateLimit = rateLimit
        }
    }
}
