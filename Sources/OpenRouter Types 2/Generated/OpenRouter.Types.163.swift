public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceMember: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var role: OpenRouter.WorkspaceMember.Role
        public var userId: String
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(createdAt: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, role: OpenRouter.WorkspaceMember.Role, userId: String, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.createdAt = createdAt
            self.id = id
            self.role = role
            self.userId = userId
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouter.WorkspaceMember.Role {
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

extension OpenRouter.WorkspaceMember {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case member
        case viewer
        case restrictedViewer
        case other(String)
    }
}
