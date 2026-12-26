public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExternalUsers: ExternalUsers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts2.ExternalUsers.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListExternalUsersResponse
            func create(_ request: OpenRouterContracts2.ExternalUsers.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.ExternalUserResponse
            func get(user: String) async throws(OpenRouter.Failure) -> OpenRouter.ExternalUserResponse
            func update(user: String, _ request: OpenRouterContracts2.ExternalUsers.Request.Update) async throws(OpenRouter.Failure) -> OpenRouter.ExternalUserResponse
            func delete(user: String) async throws(OpenRouter.Failure)
        }
    }
}

extension OpenRouterContracts2.ExternalUsers: HTTP.Interface {}

extension OpenRouterContracts2.ExternalUsers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/external-users"
        HTTP.Query.form(OpenRouterContracts2.ExternalUsers.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.ExternalUsers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/external-users"
        HTTP.Body.json(OpenRouterContracts2.ExternalUsers.Request.Create.self)
    }
}

extension OpenRouterContracts2.ExternalUsers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/external-users"
        \.user
    }
}

extension OpenRouterContracts2.ExternalUsers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/external-users"
        \.user
        HTTP.Body.json(OpenRouterContracts2.ExternalUsers.Request.Update.self)
    }
}

extension OpenRouterContracts2.ExternalUsers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/external-users"
        \.user
    }
}

extension OpenRouterContracts2.ExternalUsers {
    public enum Request {}
}

extension OpenRouterContracts2.ExternalUsers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var user: String?
        public var includeInactive: Bool?

        public init(offset: Int64? = nil, limit: Int64? = nil, user: String? = nil, includeInactive: Bool? = nil) {
            self.offset = offset
            self.limit = limit
            self.user = user
            self.includeInactive = includeInactive
        }
    }
}

extension OpenRouterContracts2.ExternalUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var user: String

        public init(user: String) {
            self.user = user
        }
    }
}

extension OpenRouterContracts2.ExternalUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var isActive: Bool

        public init(isActive: Bool) {
            self.isActive = isActive
        }
    }
}
