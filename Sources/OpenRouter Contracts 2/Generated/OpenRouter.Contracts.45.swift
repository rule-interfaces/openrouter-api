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

extension OpenRouterContracts2.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts2.Organization.Members.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Organization.Members.Reply.List
        }
    }
}

extension OpenRouterContracts2.Organization.Members: HTTP.Interface {}

extension OpenRouterContracts2.Organization.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/organization/members"
        HTTP.Query.form(OpenRouterContracts2.Organization.Members.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Organization.Members {
    public enum Request {}
}

extension OpenRouterContracts2.Organization.Members.Request {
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

extension OpenRouterContracts2.Organization.Members {
    public enum Reply {}
}

extension OpenRouterContracts2.Organization.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouterContracts2.Organization.Members.Reply.List.Data]
        public var totalCount: Int64

        public init(data: [OpenRouterContracts2.Organization.Members.Reply.List.Data], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension OpenRouterContracts2.Organization.Members.Reply.List.Data.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "org:admin": .orgAdmin
            case "org:member": .orgMember
            case "org:viewer": .orgViewer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .orgAdmin: "org:admin"
        case .orgMember: "org:member"
        case .orgViewer: "org:viewer"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Organization.Members.Reply.List.Data {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case orgAdmin
        case orgMember
        case orgViewer
        case other(String)
    }
}

extension OpenRouterContracts2.Organization.Members.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var id: String
        public var role: OpenRouterContracts2.Organization.Members.Reply.List.Data.Role
        public var externalId: String?
        public var firstName: String?
        public var lastName: String?

        public init(email: String, id: String, role: OpenRouterContracts2.Organization.Members.Reply.List.Data.Role, externalId: String? = nil, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.id = id
            self.role = role
            self.externalId = externalId
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}
