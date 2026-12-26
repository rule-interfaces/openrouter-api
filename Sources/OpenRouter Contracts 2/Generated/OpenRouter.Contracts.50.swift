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

extension OpenRouterContracts2.Presets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func list(slug: String, _ query: OpenRouterContracts2.Presets.Versions.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListPresetVersionsResponse
            func get(slug: String, version: String, _ query: OpenRouterContracts2.Presets.Versions.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouter.GetPresetVersionResponse
        }
    }
}

extension OpenRouterContracts2.Presets.Versions: HTTP.Interface {}

extension OpenRouterContracts2.Presets.Versions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/presets"
        \.slug
        "versions"
        HTTP.Query.form(OpenRouterContracts2.Presets.Versions.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Presets.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/presets"
        \.slug
        "versions"
        \.version
        HTTP.Query.form(OpenRouterContracts2.Presets.Versions.Request.GetQuery.self)
    }
}

extension OpenRouterContracts2.Presets.Versions {
    public enum Request {}
}

extension OpenRouterContracts2.Presets.Versions.Request {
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

extension OpenRouterContracts2.Presets.Versions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
        }
    }
}
