public import Coder
public import HTTP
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

extension OpenRouterContracts3.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrganizationRoleMappings: OrganizationRoleMappings.Interface, Sendable {
        public protocol Interface {
            func list() async throws(OpenRouter.Failure) -> OpenRouter.ListScimOrganizationRoleMappingsResponse
            func create(_ request: OpenRouterContracts3.Scim.OrganizationRoleMappings.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.CreateScimOrganizationRoleMappingResponse
            func delete(id: String) async throws(OpenRouter.Failure) -> OpenRouter.DeleteScimOrganizationRoleMappingResponse
        }
    }
}

extension OpenRouterContracts3.Scim.OrganizationRoleMappings: HTTP.Interface {}

extension OpenRouterContracts3.Scim.OrganizationRoleMappings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/scim/organization-role-mappings"
    }
}

extension OpenRouterContracts3.Scim.OrganizationRoleMappings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/scim/organization-role-mappings"
        HTTP.Body.json(OpenRouterContracts3.Scim.OrganizationRoleMappings.Request.Create.self)
    }
}

extension OpenRouterContracts3.Scim.OrganizationRoleMappings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/scim/organization-role-mappings"
        \.id
    }
}

extension OpenRouterContracts3.Scim.OrganizationRoleMappings {
    public enum Request {}
}

extension OpenRouterContracts3.Scim.OrganizationRoleMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var role: OpenRouterContracts3.Scim.OrganizationRoleMappings.Request.Create.Role
        public var scimGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(role: OpenRouterContracts3.Scim.OrganizationRoleMappings.Request.Create.Role, scimGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.role = role
            self.scimGroupId = scimGroupId
        }
    }
}

extension OpenRouterContracts3.Scim.OrganizationRoleMappings.Request.Create.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "member": .member
            case "viewer": .viewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .member: "member"
        case .viewer: "viewer"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Scim.OrganizationRoleMappings.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case member
        case viewer
        case other(String)
    }
}
