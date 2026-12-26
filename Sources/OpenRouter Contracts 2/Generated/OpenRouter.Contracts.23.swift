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
    public struct Capacity: Capacity.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts2.Guardrails.Policies.Capacity.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListCapacityGuardrailPoliciesResponse
            func create(_ request: OpenRouterContracts2.Guardrails.Policies.Capacity.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.CapacityGuardrailPolicyResponse
            func get(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: OpenRouterContracts2.Guardrails.Policies.Capacity.Request.GetQuery
            ) async throws(OpenRouter.Failure) -> OpenRouter.CapacityGuardrailPolicyDetailResponse
            func replace(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: OpenRouterContracts2.Guardrails.Policies.Capacity.Request.Replace
            ) async throws(OpenRouter.Failure) -> OpenRouter.CapacityGuardrailPolicyResponse
            func delete(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: OpenRouterContracts2.Guardrails.Policies.Capacity.Request.DeleteQuery
            ) async throws(OpenRouter.Failure) -> OpenRouter.DeleteGuardrailPolicyResponse
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Capacity: HTTP.Interface {}

extension OpenRouterContracts2.Guardrails.Policies.Capacity.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails/policies/capacity"
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Policies.Capacity.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Capacity.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/guardrails/policies/capacity"
        HTTP.Body.json(OpenRouterContracts2.Guardrails.Policies.Capacity.Request.Create.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Capacity.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/guardrails/policies/capacity"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Policies.Capacity.Request.GetQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Capacity.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/guardrails/policies/capacity"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(OpenRouterContracts2.Guardrails.Policies.Capacity.Request.Replace.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Capacity.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/guardrails/policies/capacity"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(OpenRouterContracts2.Guardrails.Policies.Capacity.Request.DeleteQuery.self)
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Capacity {
    public enum Request {}
}

extension OpenRouterContracts2.Guardrails.Policies.Capacity.Request {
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

extension OpenRouterContracts2.Guardrails.Policies.Capacity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: OpenRouter.GuardrailCapacityPolicyAuthoringConfig
        public var name: String
        public let policyType: OpenRouterContracts2.Guardrails.Policies.Capacity.Request.Create.PolicyType
        public var apiKeyHashes: [String]?
        public var isWorkspaceDefault: Bool?
        public var memberIds: [String]?
        public var moveExistingAssignments: Bool?
        public var optedOutApiKeyHashes: [String]?
        public var optedOutMemberIds: [String]?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            config: OpenRouter.GuardrailCapacityPolicyAuthoringConfig,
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
            self.policyType = .rateLimit
        }

        private init(
            config: OpenRouter.GuardrailCapacityPolicyAuthoringConfig,
            name: String,
            policyType: OpenRouterContracts2.Guardrails.Policies.Capacity.Request.Create.PolicyType,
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

extension OpenRouterContracts2.Guardrails.Policies.Capacity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Capacity.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: OpenRouter.GuardrailCapacityPolicyAuthoringConfig
        public var name: String
        public var apiKeyHashes: [String]?
        public var isWorkspaceDefault: Bool?
        public var memberIds: [String]?
        public var optedOutApiKeyHashes: [String]?
        public var optedOutMemberIds: [String]?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            config: OpenRouter.GuardrailCapacityPolicyAuthoringConfig,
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

extension OpenRouterContracts2.Guardrails.Policies.Capacity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Capacity.Request.Create.PolicyType {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Guardrails.Policies.Capacity.Request.Create {
    public enum PolicyType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimit = "rate_limit"
    }
}
