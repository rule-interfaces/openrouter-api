public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts1.Auth.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Code: Code.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenRouterContracts1.Auth.Keys.Code.Request.Create) async throws(OpenRouter.Failure) -> OpenRouterContracts1.Auth.Keys.Code.Reply.Create
        }
    }
}

extension OpenRouterContracts1.Auth.Keys.Code: HTTP.Interface {}

extension OpenRouterContracts1.Auth.Keys.Code.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/keys/code"
        HTTP.Body.json(OpenRouterContracts1.Auth.Keys.Code.Request.Create.self)
    }
}

extension OpenRouterContracts1.Auth.Keys.Code {
    public enum Request {}
}

extension OpenRouterContracts1.Auth.Keys.Code.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var codeChallenge: String?
        public var codeChallengeMethod: OpenRouterContracts1.Auth.Keys.Code.Request.Create.CodeChallengeMethod?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var keyLabel: String?
        public var limit: Double?
        public var usageLimitType: OpenRouterContracts1.Auth.Keys.Code.Request.Create.UsageLimitType?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            callbackUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            codeChallenge: String? = nil,
            codeChallengeMethod: OpenRouterContracts1.Auth.Keys.Code.Request.Create.CodeChallengeMethod? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            keyLabel: String? = nil,
            limit: Double? = nil,
            usageLimitType: OpenRouterContracts1.Auth.Keys.Code.Request.Create.UsageLimitType? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.callbackUrl = callbackUrl
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.expiresAt = expiresAt
            self.keyLabel = keyLabel
            self.limit = limit
            self.usageLimitType = usageLimitType
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts1.Auth.Keys.Code {
    public enum Reply {}
}

extension OpenRouterContracts1.Auth.Keys.Code.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouterContracts1.Auth.Keys.Code.Reply.Create.Data

        public init(data: OpenRouterContracts1.Auth.Keys.Code.Reply.Create.Data) {
            self.data = data
        }
    }
}

extension OpenRouterContracts1.Auth.Keys.Code.Request.Create.CodeChallengeMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "S256": .s256
            case "plain": .plain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s256: "S256"
        case .plain: "plain"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts1.Auth.Keys.Code.Request.Create.UsageLimitType {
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

extension OpenRouterContracts1.Auth.Keys.Code.Request.Create {
    public enum CodeChallengeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s256
        case plain
        case other(String)
    }
}

extension OpenRouterContracts1.Auth.Keys.Code.Request.Create {
    public enum UsageLimitType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case monthly
        case other(String)
    }
}

extension OpenRouterContracts1.Auth.Keys.Code.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var appId: Int64
        public var createdAt: String
        public var id: String

        public init(appId: Int64, createdAt: String, id: String) {
            self.appId = appId
            self.createdAt = createdAt
            self.id = id
        }
    }
}
