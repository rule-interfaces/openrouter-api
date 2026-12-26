public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouterContracts3.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts3.Scim.Groups.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListScimGroupsResponse
        }
    }
}

extension OpenRouterContracts3.Scim.Groups: HTTP.Interface {}

extension OpenRouterContracts3.Scim.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/scim/groups"
        HTTP.Query.form(OpenRouterContracts3.Scim.Groups.Request.ListQuery.self)
    }
}

extension OpenRouterContracts3.Scim.Groups {
    public enum Request {}
}

extension OpenRouterContracts3.Scim.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var displayName: String?
        public var externalId: String?

        public init(offset: Int64? = nil, limit: Int64? = nil, displayName: String? = nil, externalId: String? = nil) {
            self.offset = offset
            self.limit = limit
            self.displayName = displayName
            self.externalId = externalId
        }
    }
}
