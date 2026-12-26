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
public import OpenRouter_Types_4

extension OpenRouterContracts2.Guardrails.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Budget: Budget.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts2.Guardrails.Policies.Budget.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListBudgetGuardrailPoliciesResponse
            func create(_ request: OpenRouterContracts2.Guardrails.Policies.Budget.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.BudgetGuardrailPolicyResponse
            func get(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: OpenRouterContracts2.Guardrails.Policies.Budget.Request.GetQuery
            ) async throws(OpenRouter.Failure) -> OpenRouter.BudgetGuardrailPolicyDetailResponse
            func replace(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: OpenRouterContracts2.Guardrails.Policies.Budget.Request.Replace
            ) async throws(OpenRouter.Failure) -> OpenRouter.BudgetGuardrailPolicyResponse
            func delete(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: OpenRouterContracts2.Guardrails.Policies.Budget.Request.DeleteQuery
            ) async throws(OpenRouter.Failure) -> OpenRouter.DeleteGuardrailPolicyResponse
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Budget: HTTP.Interface {}

extension OpenRouterContracts2.Guardrails.Policies.Budget.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails/policies/budget"
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Policies.Budget.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Budget.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/guardrails/policies/budget"
        HTTP.Body.json(OpenRouterContracts2.Guardrails.Policies.Budget.Request.Create.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Budget.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails/policies/budget"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Policies.Budget.Request.GetQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Budget.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/guardrails/policies/budget"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(OpenRouterContracts2.Guardrails.Policies.Budget.Request.Replace.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Budget.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/guardrails/policies/budget"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Policies.Budget.Request.DeleteQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Budget {
    public enum Request {}
}

extension OpenRouterContracts2.Guardrails.Policies.Budget.Request {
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

extension OpenRouterContracts2.Guardrails.Policies.Budget.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: OpenRouter.GuardrailBudgetPolicyAuthoringConfig
        public var name: String
        public let policyType: OpenRouterContracts2.Guardrails.Policies.Budget.Request.Create.PolicyType
        public var apiKeyHashes: [String]?
        public var isWorkspaceDefault: Bool?
        public var memberIds: [String]?
        public var moveExistingAssignments: Bool?
        public var optedOutApiKeyHashes: [String]?
        public var optedOutMemberIds: [String]?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            config: OpenRouter.GuardrailBudgetPolicyAuthoringConfig,
            name: String,
            apiKeyHashes: [String]? = nil,
            isWorkspaceDefault: Bool? = nil,
            memberIds: [String]? = nil,
            moveExistingAssignments: Bool? = nil,
            optedOutApiKeyHashes: [String]? = nil,
            optedOutMemberIds: [String]? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.config = config
            self.name = name
            self.apiKeyHashes = apiKeyHashes
            self.isWorkspaceDefault = isWorkspaceDefault
            self.memberIds = memberIds
            self.moveExistingAssignments = moveExistingAssignments
            self.optedOutApiKeyHashes = optedOutApiKeyHashes
            self.optedOutMemberIds = optedOutMemberIds
            self.workspaceId = workspaceId
            self.policyType = .budget
        }

        private init(
            config: OpenRouter.GuardrailBudgetPolicyAuthoringConfig,
            name: String,
            policyType: OpenRouterContracts2.Guardrails.Policies.Budget.Request.Create.PolicyType,
            apiKeyHashes: [String]?,
            isWorkspaceDefault: Bool?,
            memberIds: [String]?,
            moveExistingAssignments: Bool?,
            optedOutApiKeyHashes: [String]?,
            optedOutMemberIds: [String]?,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.config = config
            self.name = name
            self.policyType = policyType
            self.apiKeyHashes = apiKeyHashes
            self.isWorkspaceDefault = isWorkspaceDefault
            self.memberIds = memberIds
            self.moveExistingAssignments = moveExistingAssignments
            self.optedOutApiKeyHashes = optedOutApiKeyHashes
            self.optedOutMemberIds = optedOutMemberIds
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Budget.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Budget.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: OpenRouter.GuardrailBudgetPolicyAuthoringConfig
        public var name: String
        public var apiKeyHashes: [String]?
        public var isWorkspaceDefault: Bool?
        public var memberIds: [String]?
        public var optedOutApiKeyHashes: [String]?
        public var optedOutMemberIds: [String]?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            config: OpenRouter.GuardrailBudgetPolicyAuthoringConfig,
            name: String,
            apiKeyHashes: [String]? = nil,
            isWorkspaceDefault: Bool? = nil,
            memberIds: [String]? = nil,
            optedOutApiKeyHashes: [String]? = nil,
            optedOutMemberIds: [String]? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.config = config
            self.name = name
            self.apiKeyHashes = apiKeyHashes
            self.isWorkspaceDefault = isWorkspaceDefault
            self.memberIds = memberIds
            self.optedOutApiKeyHashes = optedOutApiKeyHashes
            self.optedOutMemberIds = optedOutMemberIds
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Budget.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Budget.Request.Create.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Guardrails.Policies.Budget.Request.Create {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case budget
    }
}
