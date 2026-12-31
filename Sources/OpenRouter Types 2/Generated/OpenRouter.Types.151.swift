public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimGroupMapping: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var organizationId: String
        public var role: OpenRouter.ScimGroupMapping.Role
        public var scimGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: String
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(
            createdAt: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            organizationId: String,
            role: OpenRouter.ScimGroupMapping.Role,
            scimGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: String,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        ) {
            self.createdAt = createdAt
            self.id = id
            self.organizationId = organizationId
            self.role = role
            self.scimGroupId = scimGroupId
            self.updatedAt = updatedAt
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouter.ScimGroupMapping.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "admin": .admin
            case "member": .member
            case "viewer": .viewer
            case "restricted_viewer": .restrictedViewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .admin: "admin"
        case .member: "member"
        case .viewer: "viewer"
        case .restrictedViewer: "restricted_viewer"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ScimGroupMapping {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case member
        case viewer
        case restrictedViewer
        case other(String)
    }
}
