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
public import OpenRouter_Types_3

extension OpenRouterContracts4.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            var add: OpenRouterContracts4.Workspaces.Members.Add { get }
            var remove: OpenRouterContracts4.Workspaces.Members.Remove { get }
            func list(id: String, _ query: OpenRouterContracts4.Workspaces.Members.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListWorkspaceMembersResponse
        }
    }
}

extension OpenRouterContracts4.Workspaces.Members: HTTP.Interface {}

extension OpenRouterContracts4.Workspaces.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces"
        \.id
        "members"
        HTTP.Query.form(OpenRouterContracts4.Workspaces.Members.Request.ListQuery.self)
    }
}

extension OpenRouterContracts4.Workspaces.Members {
    public enum Request {}
}

extension OpenRouterContracts4.Workspaces.Members.Request {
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
