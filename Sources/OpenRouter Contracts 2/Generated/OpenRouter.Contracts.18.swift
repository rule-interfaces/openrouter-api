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

extension OpenRouterContracts2.Guardrails.Policies.Assignments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func get(
                memberId: String,
                _ query: OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.GetQuery
            ) async throws(OpenRouter.Failure) -> OpenRouter.GuardrailPolicyAssignmentResponse
            func replace(
                memberId: String,
                _ request: OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.Replace
            ) async throws(OpenRouter.Failure) -> OpenRouter.ChangeGuardrailPolicyAssignmentResponse
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.Members: HTTP.Interface {}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails/policies/assignments/members"
        \.memberId
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.GetQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/guardrails/policies/assignments/members"
        \.memberId
        HTTP.Body.json(OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.Replace.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.Members {
    public enum Request {}
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var policyType: OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.GetQuery.PolicyType
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(policyType: OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.GetQuery.PolicyType, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.policyType = policyType
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var assigned: Bool
        public var expectedAssignment: OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.Replace.ExpectedAssignment
        public var policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var policyType: OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.Replace.PolicyType
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            assigned: Bool,
            expectedAssignment: OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.Replace.ExpectedAssignment,
            policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            policyType: OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.Replace.PolicyType,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.assigned = assigned
            self.expectedAssignment = expectedAssignment
            self.policyId = policyId
            self.policyType = policyType
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.GetQuery.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.GetQuery {
    public enum PolicyType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case budget
        case modelAvailability = "model_availability"
        case moderation
        case rateLimit = "rate_limit"
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.Replace.PolicyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "budget": .budget
            case "model_availability": .modelAvailability
            case "moderation": .moderation
            case "rate_limit": .rateLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .budget: "budget"
        case .modelAvailability: "model_availability"
        case .moderation: "moderation"
        case .rateLimit: "rate_limit"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpectedAssignment: Hashable, Sendable, JSON.Coded {
        public var optedOut: Bool
        public var policyIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var workspaceDefaultPolicyIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(optedOut: Bool, policyIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], workspaceDefaultPolicyIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.optedOut = optedOut
            self.policyIds = policyIds
            self.workspaceDefaultPolicyIds = workspaceDefaultPolicyIds
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments.Members.Request.Replace {
    public enum PolicyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case budget
        case modelAvailability
        case moderation
        case rateLimit
        case other(String)
    }
}
