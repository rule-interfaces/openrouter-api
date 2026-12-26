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

extension OpenRouterContracts3.Routing.ShadowRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Targets: Targets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts3.Routing.ShadowRules.Targets.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListShadowRuleTargetsResponse
        }
    }
}

extension OpenRouterContracts3.Routing.ShadowRules.Targets: HTTP.Interface {}

extension OpenRouterContracts3.Routing.ShadowRules.Targets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/routing/shadow-rules/targets"
        HTTP.Query.form(OpenRouterContracts3.Routing.ShadowRules.Targets.Request.ListQuery.self)
    }
}

extension OpenRouterContracts3.Routing.ShadowRules.Targets {
    public enum Request {}
}

extension OpenRouterContracts3.Routing.ShadowRules.Targets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var model: String?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, model: String? = nil) {
            self.workspaceId = workspaceId
            self.model = model
        }
    }
}
