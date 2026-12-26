public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts2.Keys.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Keys.Reply.List
            func create(_ request: OpenRouterContracts2.Keys.Request.Create) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Keys.Reply.Create
            func get(hash: String) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Keys.Reply.Get
            func update(hash: String, _ request: OpenRouterContracts2.Keys.Request.Update) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Keys.Reply.Update
            func delete(hash: String) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Keys.Reply.Delete
        }
    }
}

extension OpenRouterContracts2.Keys: HTTP.Interface {}

extension OpenRouterContracts2.Keys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/keys"
        HTTP.Query.form(OpenRouterContracts2.Keys.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/keys"
        HTTP.Body.json(OpenRouterContracts2.Keys.Request.Create.self)
    }
}

extension OpenRouterContracts2.Keys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/keys"
        \.hash
    }
}

extension OpenRouterContracts2.Keys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/keys"
        \.hash
        HTTP.Body.json(OpenRouterContracts2.Keys.Request.Update.self)
    }
}

extension OpenRouterContracts2.Keys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/keys"
        \.hash
    }
}

extension OpenRouterContracts2.Keys {
    public enum Request {}
}

extension OpenRouterContracts2.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeDisabled: Bool?
        public var includeExpired: Bool?
        public var offset: Int64?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tag: String?
        public var creatorUserId: String?

        public init(
            includeDisabled: Bool? = nil,
            includeExpired: Bool? = nil,
            offset: Int64? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tag: String? = nil,
            creatorUserId: String? = nil
        ) {
            self.includeDisabled = includeDisabled
            self.includeExpired = includeExpired
            self.offset = offset
            self.workspaceId = workspaceId
            self.tag = tag
            self.creatorUserId = creatorUserId
        }
    }
}

extension OpenRouterContracts2.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var creatorUserId: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var external: OpenRouterContracts2.Keys.Request.Create.External?
        public var includeByokInLimit: Bool?
        public var limit: Double?
        public var limitReset: OpenRouterContracts2.Keys.Request.Create.LimitReset?
        public var tags: [OpenRouterContracts2.Keys.Request.Create.Tags]?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            name: String,
            creatorUserId: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            external: OpenRouterContracts2.Keys.Request.Create.External? = nil,
            includeByokInLimit: Bool? = nil,
            limit: Double? = nil,
            limitReset: OpenRouterContracts2.Keys.Request.Create.LimitReset? = nil,
            tags: [OpenRouterContracts2.Keys.Request.Create.Tags]? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.name = name
            self.creatorUserId = creatorUserId
            self.expiresAt = expiresAt
            self.external = external
            self.includeByokInLimit = includeByokInLimit
            self.limit = limit
            self.limitReset = limitReset
            self.tags = tags
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?
        public var includeByokInLimit: Bool?
        public var limit: Double?
        public var limitReset: OpenRouterContracts2.Keys.Request.Update.LimitReset?
        public var name: String?
        public var tags: [OpenRouterContracts2.Keys.Request.Update.Tags]?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            disabled: Bool? = nil,
            includeByokInLimit: Bool? = nil,
            limit: Double? = nil,
            limitReset: OpenRouterContracts2.Keys.Request.Update.LimitReset? = nil,
            name: String? = nil,
            tags: [OpenRouterContracts2.Keys.Request.Update.Tags]? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.disabled = disabled
            self.includeByokInLimit = includeByokInLimit
            self.limit = limit
            self.limitReset = limitReset
            self.name = name
            self.tags = tags
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Keys {
    public enum Reply {}
}

extension OpenRouterContracts2.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouterContracts2.Keys.Reply.List.Data]

        public init(data: [OpenRouterContracts2.Keys.Reply.List.Data]) {
            self.data = data
        }
    }
}

extension OpenRouterContracts2.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouterContracts2.Keys.Reply.Create.Data
        public var key: String

        public init(data: OpenRouterContracts2.Keys.Reply.Create.Data, key: String) {
            self.data = data
            self.key = key
        }
    }
}

extension OpenRouterContracts2.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouterContracts2.Keys.Reply.Get.Data

        public init(data: OpenRouterContracts2.Keys.Reply.Get.Data) {
            self.data = data
        }
    }
}

extension OpenRouterContracts2.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouterContracts2.Keys.Reply.Update.Data
        public var propagationSeconds: Double?

        public init(data: OpenRouterContracts2.Keys.Reply.Update.Data, propagationSeconds: Double? = nil) {
            self.data = data
            self.propagationSeconds = propagationSeconds
        }
    }
}

extension OpenRouterContracts2.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let deleted: OpenRouterContracts2.Keys.Reply.Delete.Deleted
        public var propagationSeconds: Double

        public init(propagationSeconds: Double) {
            self.propagationSeconds = propagationSeconds
            self.deleted = .`true`
        }

        private init(deleted: OpenRouterContracts2.Keys.Reply.Delete.Deleted, propagationSeconds: Double) {
            self.deleted = deleted
            self.propagationSeconds = propagationSeconds
        }
    }
}

extension OpenRouterContracts2.Keys.Reply.List.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String?

        public init(key: String, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension OpenRouterContracts2.Keys.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var byokUsage: Double
        public var byokUsageDaily: Double
        public var byokUsageMonthly: Double
        public var byokUsageWeekly: Double
        public var createdAt: String
        public var disabled: Bool
        public var hash: String
        public var includeByokInLimit: Bool
        public var label: String
        public var name: String
        public var tags: [OpenRouterContracts2.Keys.Reply.List.Data.Tags]
        public var usage: Double
        public var usageDaily: Double
        public var usageMonthly: Double
        public var usageWeekly: Double
        public var workspaceId: String
        public var creatorUserId: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var externalUser: String?
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Double?
        public var limitRemaining: Double?
        public var limitReset: String?
        public var updatedAt: String?

        public init(
            byokUsage: Double,
            byokUsageDaily: Double,
            byokUsageMonthly: Double,
            byokUsageWeekly: Double,
            createdAt: String,
            disabled: Bool,
            hash: String,
            includeByokInLimit: Bool,
            label: String,
            name: String,
            tags: [OpenRouterContracts2.Keys.Reply.List.Data.Tags],
            usage: Double,
            usageDaily: Double,
            usageMonthly: Double,
            usageWeekly: Double,
            workspaceId: String,
            creatorUserId: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            externalUser: String? = nil,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Double? = nil,
            limitRemaining: Double? = nil,
            limitReset: String? = nil,
            updatedAt: String? = nil
        ) {
            self.byokUsage = byokUsage
            self.byokUsageDaily = byokUsageDaily
            self.byokUsageMonthly = byokUsageMonthly
            self.byokUsageWeekly = byokUsageWeekly
            self.createdAt = createdAt
            self.disabled = disabled
            self.hash = hash
            self.includeByokInLimit = includeByokInLimit
            self.label = label
            self.name = name
            self.tags = tags
            self.usage = usage
            self.usageDaily = usageDaily
            self.usageMonthly = usageMonthly
            self.usageWeekly = usageWeekly
            self.workspaceId = workspaceId
            self.creatorUserId = creatorUserId
            self.expiresAt = expiresAt
            self.externalUser = externalUser
            self.lastUsedAt = lastUsedAt
            self.limit = limit
            self.limitRemaining = limitRemaining
            self.limitReset = limitReset
            self.updatedAt = updatedAt
        }
    }
}

extension OpenRouterContracts2.Keys.Request.Create.LimitReset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Keys.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct External: Hashable, Sendable, JSON.Coded {
        public var user: String

        public init(user: String) {
            self.user = user
        }
    }
}

extension OpenRouterContracts2.Keys.Request.Create {
    public enum LimitReset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension OpenRouterContracts2.Keys.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String?

        public init(key: String, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension OpenRouterContracts2.Keys.Reply.Create.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String?

        public init(key: String, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension OpenRouterContracts2.Keys.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var byokUsage: Double
        public var byokUsageDaily: Double
        public var byokUsageMonthly: Double
        public var byokUsageWeekly: Double
        public var createdAt: String
        public var disabled: Bool
        public var hash: String
        public var includeByokInLimit: Bool
        public var label: String
        public var name: String
        public var tags: [OpenRouterContracts2.Keys.Reply.Create.Data.Tags]
        public var usage: Double
        public var usageDaily: Double
        public var usageMonthly: Double
        public var usageWeekly: Double
        public var workspaceId: String
        public var creatorUserId: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var externalUser: String?
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Double?
        public var limitRemaining: Double?
        public var limitReset: String?
        public var updatedAt: String?

        public init(
            byokUsage: Double,
            byokUsageDaily: Double,
            byokUsageMonthly: Double,
            byokUsageWeekly: Double,
            createdAt: String,
            disabled: Bool,
            hash: String,
            includeByokInLimit: Bool,
            label: String,
            name: String,
            tags: [OpenRouterContracts2.Keys.Reply.Create.Data.Tags],
            usage: Double,
            usageDaily: Double,
            usageMonthly: Double,
            usageWeekly: Double,
            workspaceId: String,
            creatorUserId: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            externalUser: String? = nil,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Double? = nil,
            limitRemaining: Double? = nil,
            limitReset: String? = nil,
            updatedAt: String? = nil
        ) {
            self.byokUsage = byokUsage
            self.byokUsageDaily = byokUsageDaily
            self.byokUsageMonthly = byokUsageMonthly
            self.byokUsageWeekly = byokUsageWeekly
            self.createdAt = createdAt
            self.disabled = disabled
            self.hash = hash
            self.includeByokInLimit = includeByokInLimit
            self.label = label
            self.name = name
            self.tags = tags
            self.usage = usage
            self.usageDaily = usageDaily
            self.usageMonthly = usageMonthly
            self.usageWeekly = usageWeekly
            self.workspaceId = workspaceId
            self.creatorUserId = creatorUserId
            self.expiresAt = expiresAt
            self.externalUser = externalUser
            self.lastUsedAt = lastUsedAt
            self.limit = limit
            self.limitRemaining = limitRemaining
            self.limitReset = limitReset
            self.updatedAt = updatedAt
        }
    }
}

extension OpenRouterContracts2.Keys.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String?

        public init(key: String, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension OpenRouterContracts2.Keys.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var byokUsage: Double
        public var byokUsageDaily: Double
        public var byokUsageMonthly: Double
        public var byokUsageWeekly: Double
        public var createdAt: String
        public var disabled: Bool
        public var hash: String
        public var includeByokInLimit: Bool
        public var label: String
        public var name: String
        public var tags: [OpenRouterContracts2.Keys.Reply.Get.Data.Tags]
        public var usage: Double
        public var usageDaily: Double
        public var usageMonthly: Double
        public var usageWeekly: Double
        public var workspaceId: String
        public var creatorUserId: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var externalUser: String?
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Double?
        public var limitRemaining: Double?
        public var limitReset: String?
        public var updatedAt: String?

        public init(
            byokUsage: Double,
            byokUsageDaily: Double,
            byokUsageMonthly: Double,
            byokUsageWeekly: Double,
            createdAt: String,
            disabled: Bool,
            hash: String,
            includeByokInLimit: Bool,
            label: String,
            name: String,
            tags: [OpenRouterContracts2.Keys.Reply.Get.Data.Tags],
            usage: Double,
            usageDaily: Double,
            usageMonthly: Double,
            usageWeekly: Double,
            workspaceId: String,
            creatorUserId: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            externalUser: String? = nil,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Double? = nil,
            limitRemaining: Double? = nil,
            limitReset: String? = nil,
            updatedAt: String? = nil
        ) {
            self.byokUsage = byokUsage
            self.byokUsageDaily = byokUsageDaily
            self.byokUsageMonthly = byokUsageMonthly
            self.byokUsageWeekly = byokUsageWeekly
            self.createdAt = createdAt
            self.disabled = disabled
            self.hash = hash
            self.includeByokInLimit = includeByokInLimit
            self.label = label
            self.name = name
            self.tags = tags
            self.usage = usage
            self.usageDaily = usageDaily
            self.usageMonthly = usageMonthly
            self.usageWeekly = usageWeekly
            self.workspaceId = workspaceId
            self.creatorUserId = creatorUserId
            self.expiresAt = expiresAt
            self.externalUser = externalUser
            self.lastUsedAt = lastUsedAt
            self.limit = limit
            self.limitRemaining = limitRemaining
            self.limitReset = limitReset
            self.updatedAt = updatedAt
        }
    }
}

extension OpenRouterContracts2.Keys.Request.Update.LimitReset {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "daily": .daily
            case "weekly": .weekly
            case "monthly": .monthly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "daily"
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Keys.Request.Update {
    public enum LimitReset: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension OpenRouterContracts2.Keys.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String?

        public init(key: String, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension OpenRouterContracts2.Keys.Reply.Update.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tags: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String?

        public init(key: String, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension OpenRouterContracts2.Keys.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var byokUsage: Double
        public var byokUsageDaily: Double
        public var byokUsageMonthly: Double
        public var byokUsageWeekly: Double
        public var createdAt: String
        public var disabled: Bool
        public var hash: String
        public var includeByokInLimit: Bool
        public var label: String
        public var name: String
        public var tags: [OpenRouterContracts2.Keys.Reply.Update.Data.Tags]
        public var usage: Double
        public var usageDaily: Double
        public var usageMonthly: Double
        public var usageWeekly: Double
        public var workspaceId: String
        public var creatorUserId: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var externalUser: String?
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Double?
        public var limitRemaining: Double?
        public var limitReset: String?
        public var updatedAt: String?

        public init(
            byokUsage: Double,
            byokUsageDaily: Double,
            byokUsageMonthly: Double,
            byokUsageWeekly: Double,
            createdAt: String,
            disabled: Bool,
            hash: String,
            includeByokInLimit: Bool,
            label: String,
            name: String,
            tags: [OpenRouterContracts2.Keys.Reply.Update.Data.Tags],
            usage: Double,
            usageDaily: Double,
            usageMonthly: Double,
            usageWeekly: Double,
            workspaceId: String,
            creatorUserId: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            externalUser: String? = nil,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Double? = nil,
            limitRemaining: Double? = nil,
            limitReset: String? = nil,
            updatedAt: String? = nil
        ) {
            self.byokUsage = byokUsage
            self.byokUsageDaily = byokUsageDaily
            self.byokUsageMonthly = byokUsageMonthly
            self.byokUsageWeekly = byokUsageWeekly
            self.createdAt = createdAt
            self.disabled = disabled
            self.hash = hash
            self.includeByokInLimit = includeByokInLimit
            self.label = label
            self.name = name
            self.tags = tags
            self.usage = usage
            self.usageDaily = usageDaily
            self.usageMonthly = usageMonthly
            self.usageWeekly = usageWeekly
            self.workspaceId = workspaceId
            self.creatorUserId = creatorUserId
            self.expiresAt = expiresAt
            self.externalUser = externalUser
            self.lastUsedAt = lastUsedAt
            self.limit = limit
            self.limitRemaining = limitRemaining
            self.limitReset = limitReset
            self.updatedAt = updatedAt
        }
    }
}

extension OpenRouterContracts2.Keys.Reply.Delete.Deleted {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension OpenRouterContracts2.Keys.Reply.Delete {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
