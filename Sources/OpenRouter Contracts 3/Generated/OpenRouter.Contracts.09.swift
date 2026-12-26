public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouterContracts3.Routing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ShadowRules: ShadowRules.Interface, Sendable {
        public protocol Interface {
            var targets: OpenRouterContracts3.Routing.ShadowRules.Targets { get }
            func list(_ query: OpenRouterContracts3.Routing.ShadowRules.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListShadowRulesResponse
            func create(_ request: OpenRouterContracts3.Routing.ShadowRules.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.ShadowRuleResponse
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.ShadowRuleResponse
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: OpenRouterContracts3.Routing.ShadowRules.Request.Update
            ) async throws(OpenRouter.Failure) -> OpenRouter.ShadowRuleResponse
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.DeleteShadowRuleResponse
        }
    }
}

extension OpenRouterContracts3.Routing.ShadowRules: HTTP.Interface {}

extension OpenRouterContracts3.Routing.ShadowRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/routing/shadow-rules"
        HTTP.Query.form(OpenRouterContracts3.Routing.ShadowRules.Request.ListQuery.self)
    }
}

extension OpenRouterContracts3.Routing.ShadowRules.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/routing/shadow-rules"
        HTTP.Body.json(OpenRouterContracts3.Routing.ShadowRules.Request.Create.self)
    }
}

extension OpenRouterContracts3.Routing.ShadowRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/routing/shadow-rules/targets")
        "api/v1/routing/shadow-rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension OpenRouterContracts3.Routing.ShadowRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/routing/shadow-rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(OpenRouterContracts3.Routing.ShadowRules.Request.Update.self)
    }
}

extension OpenRouterContracts3.Routing.ShadowRules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/routing/shadow-rules"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension OpenRouterContracts3.Routing.ShadowRules {
    public enum Request {}
}

extension OpenRouterContracts3.Routing.ShadowRules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts3.Routing.ShadowRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sourceModel: String
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var enabled: Bool?
        public var samplePercent: Int64?
        public var targetByokKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var targetEndpointId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var targetModel: String?

        public init(
            sourceModel: String,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            enabled: Bool? = nil,
            samplePercent: Int64? = nil,
            targetByokKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetEndpointId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetModel: String? = nil
        ) {
            self.sourceModel = sourceModel
            self.workspaceId = workspaceId
            self.enabled = enabled
            self.samplePercent = samplePercent
            self.targetByokKeyId = targetByokKeyId
            self.targetEndpointId = targetEndpointId
            self.targetModel = targetModel
        }
    }
}

extension OpenRouterContracts3.Routing.ShadowRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var samplePercent: Int64?
        public var sourceModel: String?
        public var targetByokKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var targetEndpointId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var targetModel: String?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            enabled: Bool? = nil,
            samplePercent: Int64? = nil,
            sourceModel: String? = nil,
            targetByokKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetEndpointId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetModel: String? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.enabled = enabled
            self.samplePercent = samplePercent
            self.sourceModel = sourceModel
            self.targetByokKeyId = targetByokKeyId
            self.targetEndpointId = targetEndpointId
            self.targetModel = targetModel
            self.workspaceId = workspaceId
        }
    }
}
