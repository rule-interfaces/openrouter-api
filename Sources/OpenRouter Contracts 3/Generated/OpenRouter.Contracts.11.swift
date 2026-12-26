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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouterContracts3.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GroupMappings: GroupMappings.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts3.Scim.GroupMappings.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListScimGroupMappingsResponse
            func create(_ request: OpenRouterContracts3.Scim.GroupMappings.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.CreateScimGroupMappingResponse
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.GetScimGroupMappingResponse
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: OpenRouterContracts3.Scim.GroupMappings.Request.Update
            ) async throws(OpenRouter.Failure) -> OpenRouter.UpdateScimGroupMappingResponse
            func delete(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery
            ) async throws(OpenRouter.Failure) -> OpenRouter.DeleteScimGroupMappingResponse
        }
    }
}

extension OpenRouterContracts3.Scim.GroupMappings: HTTP.Interface {}

extension OpenRouterContracts3.Scim.GroupMappings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/scim/group-mappings"
        HTTP.Query.form(OpenRouterContracts3.Scim.GroupMappings.Request.ListQuery.self)
    }
}

extension OpenRouterContracts3.Scim.GroupMappings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/scim/group-mappings"
        HTTP.Body.json(OpenRouterContracts3.Scim.GroupMappings.Request.Create.self)
    }
}

extension OpenRouterContracts3.Scim.GroupMappings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/scim/group-mappings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension OpenRouterContracts3.Scim.GroupMappings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/scim/group-mappings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(OpenRouterContracts3.Scim.GroupMappings.Request.Update.self)
    }
}

extension OpenRouterContracts3.Scim.GroupMappings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/scim/group-mappings"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery.self)
    }
}

extension OpenRouterContracts3.Scim.GroupMappings {
    public enum Request {}
}

extension OpenRouterContracts3.Scim.GroupMappings.Request {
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

extension OpenRouterContracts3.Scim.GroupMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var role: OpenRouterContracts3.Scim.GroupMappings.Request.Create.Role
        public var scimGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(role: OpenRouterContracts3.Scim.GroupMappings.Request.Create.Role, scimGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.role = role
            self.scimGroupId = scimGroupId
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts3.Scim.GroupMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var role: OpenRouterContracts3.Scim.GroupMappings.Request.Update.Role

        public init(role: OpenRouterContracts3.Scim.GroupMappings.Request.Update.Role) {
            self.role = role
        }
    }
}

extension OpenRouterContracts3.Scim.GroupMappings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var keepMembers: OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery.KeepMembers

        public init(keepMembers: OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery.KeepMembers) {
            self.keepMembers = keepMembers
        }
    }
}

extension OpenRouterContracts3.Scim.GroupMappings.Request.Create.Role {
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

extension OpenRouterContracts3.Scim.GroupMappings.Request.Create {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case member
        case viewer
        case restrictedViewer
        case other(String)
    }
}

extension OpenRouterContracts3.Scim.GroupMappings.Request.Update.Role {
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

extension OpenRouterContracts3.Scim.GroupMappings.Request.Update {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case admin
        case member
        case viewer
        case restrictedViewer
        case other(String)
    }
}

extension OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery.KeepMembers.Choice {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery.KeepMembers {
    public static var fields: OpenRouter.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenRouter.read(OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery.KeepMembers.Choice.fields, node) { return .choice(value) }
                if let value = OpenRouter.read(Bool.fields, node) { return .flag(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery.KeepMembers.Choice.fields.serialize(value, into: &node)
                case .flag(let value): try Bool.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery.KeepMembers {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery {
    public indirect enum KeepMembers: Hashable, Sendable, Form.Coded {
        case choice(OpenRouterContracts3.Scim.GroupMappings.Request.DeleteQuery.KeepMembers.Choice)
        case flag(Bool)
        case other(String)
    }
}
