public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimOrganizationRoleMapping: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: String
        public var precedence: Int64
        public var role: OpenRouter.ScimOrganizationRoleMapping.Role
        public var scimGroupDisplayName: String
        public var updatedAt: String
        public var scimGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            createdAt: String,
            id: String,
            precedence: Int64,
            role: OpenRouter.ScimOrganizationRoleMapping.Role,
            scimGroupDisplayName: String,
            updatedAt: String,
            scimGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.precedence = precedence
            self.role = role
            self.scimGroupDisplayName = scimGroupDisplayName
            self.updatedAt = updatedAt
            self.scimGroupId = scimGroupId
        }
    }
}

extension OpenRouter.ScimOrganizationRoleMapping.Role {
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

extension OpenRouter.ScimOrganizationRoleMapping {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case member
        case viewer
        case other(String)
    }
}
