public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts4.Workspaces.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Remove: Remove.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: OpenRouterContracts4.Workspaces.Members.Remove.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.BulkRemoveWorkspaceMembersResponse
        }
    }
}

extension OpenRouterContracts4.Workspaces.Members.Remove: HTTP.Interface {}

extension OpenRouterContracts4.Workspaces.Members.Remove.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/workspaces"
        \.id
        "members/remove"
        HTTP.Body.json(OpenRouterContracts4.Workspaces.Members.Remove.Request.Create.self)
    }
}

extension OpenRouterContracts4.Workspaces.Members.Remove {
    public enum Request {}
}

extension OpenRouterContracts4.Workspaces.Members.Remove.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userIds: [String]

        public init(userIds: [String]) {
            self.userIds = userIds
        }
    }
}
