public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultRoutingTable: Hashable, Sendable, JSON.Coded {
        public var agentId: String
        public var customOrigins: [OpenRouter.VaultRoutingTable.CustomOrigins]
        public var github: OpenRouter.VaultRoutingTable.Github
        public var google: OpenRouter.VaultRoutingTable.Google
        public var hostRules: [OpenRouter.VaultRoutingTable.HostRules]
        public var mcpOrigins: [OpenRouter.VaultRoutingTable.McpOrigins]
        public var readAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var secrets: [OpenRouter.VaultRoutingTable.Secrets]
        public var slack: OpenRouter.VaultRoutingTable.Slack

        public init(
            agentId: String,
            customOrigins: [OpenRouter.VaultRoutingTable.CustomOrigins],
            github: OpenRouter.VaultRoutingTable.Github,
            google: OpenRouter.VaultRoutingTable.Google,
            hostRules: [OpenRouter.VaultRoutingTable.HostRules],
            mcpOrigins: [OpenRouter.VaultRoutingTable.McpOrigins],
            readAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            secrets: [OpenRouter.VaultRoutingTable.Secrets],
            slack: OpenRouter.VaultRoutingTable.Slack
        ) {
            self.agentId = agentId
            self.customOrigins = customOrigins
            self.github = github
            self.google = google
            self.hostRules = hostRules
            self.mcpOrigins = mcpOrigins
            self.readAt = readAt
            self.secrets = secrets
            self.slack = slack
        }
    }
}

extension OpenRouter.VaultRoutingTable.CustomOrigins.Status.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usable": .usable
            case "no_credential": .noCredential
            case "failing": .failing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usable: "usable"
        case .noCredential: "no_credential"
        case .failing: "failing"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VaultRoutingTable.CustomOrigins.Status {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usable
        case noCredential
        case failing
        case other(String)
    }
}

extension OpenRouter.VaultRoutingTable.CustomOrigins {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var state: OpenRouter.VaultRoutingTable.CustomOrigins.Status.State
        public var failure: String?

        public init(state: OpenRouter.VaultRoutingTable.CustomOrigins.Status.State, failure: String? = nil) {
            self.state = state
            self.failure = failure
        }
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps.Installations.AccountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "user": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .user: "user"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps.Installations.Coverage.Selection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "selected": .selected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .selected: "selected"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps.Installations.Coverage {
    public enum Selection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case selected
        case other(String)
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps.Installations.ShadowedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "installation": .installation
            case "token": .token
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .installation: "installation"
        case .token: "token"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps.Installations {
    public enum AccountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case user
        case other(String)
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps.Installations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Coverage: Hashable, Sendable, JSON.Coded {
        public var checkedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var selection: OpenRouter.VaultRoutingTable.Github.Apps.Installations.Coverage.Selection
        public var repositoryCount: Int64?

        public init(checkedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, selection: OpenRouter.VaultRoutingTable.Github.Apps.Installations.Coverage.Selection, repositoryCount: Int64? = nil) {
            self.checkedAt = checkedAt
            self.selection = selection
            self.repositoryCount = repositoryCount
        }
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps.Installations {
    public enum ShadowedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case installation
        case token
        case other(String)
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps.MemberLinks.Via {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app_link": .appLink
            case "token": .token
            case "any_link": .anyLink
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appLink: "app_link"
        case .token: "token"
        case .anyLink: "any_link"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps.MemberLinks {
    public enum Via: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appLink
        case token
        case anyLink
        case other(String)
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace": .workspace
            case "intern": .intern
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspace: "workspace"
        case .intern: "intern"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Installations: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var credentialId: String
        public var holdsToken: Bool
        public var isEnabled: Bool
        public var isOffForIntern: Bool
        public var accountType: OpenRouter.VaultRoutingTable.Github.Apps.Installations.AccountType?
        public var coverage: OpenRouter.VaultRoutingTable.Github.Apps.Installations.Coverage?
        public var shadowedBy: OpenRouter.VaultRoutingTable.Github.Apps.Installations.ShadowedBy?

        public init(
            account: String,
            credentialId: String,
            holdsToken: Bool,
            isEnabled: Bool,
            isOffForIntern: Bool,
            accountType: OpenRouter.VaultRoutingTable.Github.Apps.Installations.AccountType? = nil,
            coverage: OpenRouter.VaultRoutingTable.Github.Apps.Installations.Coverage? = nil,
            shadowedBy: OpenRouter.VaultRoutingTable.Github.Apps.Installations.ShadowedBy? = nil
        ) {
            self.account = account
            self.credentialId = credentialId
            self.holdsToken = holdsToken
            self.isEnabled = isEnabled
            self.isOffForIntern = isOffForIntern
            self.accountType = accountType
            self.coverage = coverage
            self.shadowedBy = shadowedBy
        }
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberLinks: Hashable, Sendable, JSON.Coded {
        public var holdsToken: Bool
        public var login: String
        public var via: OpenRouter.VaultRoutingTable.Github.Apps.MemberLinks.Via

        public init(holdsToken: Bool, login: String, via: OpenRouter.VaultRoutingTable.Github.Apps.MemberLinks.Via) {
            self.holdsToken = holdsToken
            self.login = login
            self.via = via
        }
    }
}

extension OpenRouter.VaultRoutingTable.Github.Apps {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspace
        case intern
        case other(String)
    }
}

extension OpenRouter.VaultRoutingTable.Github.Tokens.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace": .workspace
            case "intern": .intern
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspace: "workspace"
        case .intern: "intern"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VaultRoutingTable.Github.Tokens {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspace
        case intern
        case other(String)
    }
}

extension OpenRouter.VaultRoutingTable.Github {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Apps: Hashable, Sendable, JSON.Coded {
        public var installations: [OpenRouter.VaultRoutingTable.Github.Apps.Installations]
        public var memberLinks: [OpenRouter.VaultRoutingTable.Github.Apps.MemberLinks]
        public var scope: OpenRouter.VaultRoutingTable.Github.Apps.Scope
        public var appId: String?
        public var appSlug: String?

        public init(
            installations: [OpenRouter.VaultRoutingTable.Github.Apps.Installations],
            memberLinks: [OpenRouter.VaultRoutingTable.Github.Apps.MemberLinks],
            scope: OpenRouter.VaultRoutingTable.Github.Apps.Scope,
            appId: String? = nil,
            appSlug: String? = nil
        ) {
            self.installations = installations
            self.memberLinks = memberLinks
            self.scope = scope
            self.appId = appId
            self.appSlug = appSlug
        }
    }
}

extension OpenRouter.VaultRoutingTable.Github {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tokens: Hashable, Sendable, JSON.Coded {
        public var holdsToken: Bool
        public var login: String
        public var scope: OpenRouter.VaultRoutingTable.Github.Tokens.Scope
        public var owner: String?
        public var repositoryCount: Int64?

        public init(holdsToken: Bool, login: String, scope: OpenRouter.VaultRoutingTable.Github.Tokens.Scope, owner: String? = nil, repositoryCount: Int64? = nil) {
            self.holdsToken = holdsToken
            self.login = login
            self.scope = scope
            self.owner = owner
            self.repositoryCount = repositoryCount
        }
    }
}

extension OpenRouter.VaultRoutingTable.Google.Accounts.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace": .workspace
            case "intern": .intern
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspace: "workspace"
        case .intern: "intern"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VaultRoutingTable.Google.Accounts {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspace
        case intern
        case other(String)
    }
}

extension OpenRouter.VaultRoutingTable.Google {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accounts: Hashable, Sendable, JSON.Coded {
        public var delegatedCapabilities: [String]
        public var email: String
        public var holdsGrant: Bool
        public var isDelegatedToIntern: Bool
        public var scope: OpenRouter.VaultRoutingTable.Google.Accounts.Scope

        public init(delegatedCapabilities: [String], email: String, holdsGrant: Bool, isDelegatedToIntern: Bool, scope: OpenRouter.VaultRoutingTable.Google.Accounts.Scope) {
            self.delegatedCapabilities = delegatedCapabilities
            self.email = email
            self.holdsGrant = holdsGrant
            self.isDelegatedToIntern = isDelegatedToIntern
            self.scope = scope
        }
    }
}

extension OpenRouter.VaultRoutingTable.McpOrigins.Status.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "usable": .usable
            case "no_credential": .noCredential
            case "failing": .failing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .usable: "usable"
        case .noCredential: "no_credential"
        case .failing: "failing"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VaultRoutingTable.McpOrigins.Status {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case usable
        case noCredential
        case failing
        case other(String)
    }
}

extension OpenRouter.VaultRoutingTable.McpOrigins {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routes: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var pathPrefix: String?

        public init(host: String, pathPrefix: String? = nil) {
            self.host = host
            self.pathPrefix = pathPrefix
        }
    }
}

extension OpenRouter.VaultRoutingTable.McpOrigins {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Status: Hashable, Sendable, JSON.Coded {
        public var state: OpenRouter.VaultRoutingTable.McpOrigins.Status.State
        public var failure: String?

        public init(state: OpenRouter.VaultRoutingTable.McpOrigins.Status.State, failure: String? = nil) {
            self.state = state
            self.failure = failure
        }
    }
}

extension OpenRouter.VaultRoutingTable.Secrets.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "intern": .intern
            case "attached": .attached
            case "workspace": .workspace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .intern: "intern"
        case .attached: "attached"
        case .workspace: "workspace"
        case .other(let value): value
        }
    }
}

extension OpenRouter.VaultRoutingTable.Secrets {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case intern
        case attached
        case workspace
        case other(String)
    }
}

extension OpenRouter.VaultRoutingTable.Slack {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberLinks: Hashable, Sendable, JSON.Coded {
        public var holdsToken: Bool
        public var slackUserId: String

        public init(holdsToken: Bool, slackUserId: String) {
            self.holdsToken = holdsToken
            self.slackUserId = slackUserId
        }
    }
}

extension OpenRouter.VaultRoutingTable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomOrigins: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var status: OpenRouter.VaultRoutingTable.CustomOrigins.Status
        public var pathPrefix: String?

        public init(host: String, status: OpenRouter.VaultRoutingTable.CustomOrigins.Status, pathPrefix: String? = nil) {
            self.host = host
            self.status = status
            self.pathPrefix = pathPrefix
        }
    }
}

extension OpenRouter.VaultRoutingTable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Github: Hashable, Sendable, JSON.Coded {
        public var apps: [OpenRouter.VaultRoutingTable.Github.Apps]
        public var tokens: [OpenRouter.VaultRoutingTable.Github.Tokens]

        public init(apps: [OpenRouter.VaultRoutingTable.Github.Apps], tokens: [OpenRouter.VaultRoutingTable.Github.Tokens]) {
            self.apps = apps
            self.tokens = tokens
        }
    }
}

extension OpenRouter.VaultRoutingTable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Google: Hashable, Sendable, JSON.Coded {
        public var accounts: [OpenRouter.VaultRoutingTable.Google.Accounts]
        public var canSuggestLink: Bool?

        public init(accounts: [OpenRouter.VaultRoutingTable.Google.Accounts], canSuggestLink: Bool? = nil) {
            self.accounts = accounts
            self.canSuggestLink = canSuggestLink
        }
    }
}

extension OpenRouter.VaultRoutingTable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostRules: Hashable, Sendable, JSON.Coded {
        public var holdsSecret: Bool
        public var host: String
        public var secretName: String

        public init(holdsSecret: Bool, host: String, secretName: String) {
            self.holdsSecret = holdsSecret
            self.host = host
            self.secretName = secretName
        }
    }
}

extension OpenRouter.VaultRoutingTable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpOrigins: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var isPersonal: Bool
        public var routes: [OpenRouter.VaultRoutingTable.McpOrigins.Routes]
        public var accountKey: String?
        public var status: OpenRouter.VaultRoutingTable.McpOrigins.Status?

        public init(
            host: String,
            isPersonal: Bool,
            routes: [OpenRouter.VaultRoutingTable.McpOrigins.Routes],
            accountKey: String? = nil,
            status: OpenRouter.VaultRoutingTable.McpOrigins.Status? = nil
        ) {
            self.host = host
            self.isPersonal = isPersonal
            self.routes = routes
            self.accountKey = accountKey
            self.status = status
        }
    }
}

extension OpenRouter.VaultRoutingTable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Secrets: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var name: String
        public var scope: OpenRouter.VaultRoutingTable.Secrets.Scope
        public var hosts: [String]?

        public init(createdAt: String, name: String, scope: OpenRouter.VaultRoutingTable.Secrets.Scope, hosts: [String]? = nil) {
            self.createdAt = createdAt
            self.name = name
            self.scope = scope
            self.hosts = hosts
        }
    }
}

extension OpenRouter.VaultRoutingTable {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Slack: Hashable, Sendable, JSON.Coded {
        public var memberLinks: [OpenRouter.VaultRoutingTable.Slack.MemberLinks]

        public init(memberLinks: [OpenRouter.VaultRoutingTable.Slack.MemberLinks]) {
            self.memberLinks = memberLinks
        }
    }
}
