public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts1.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            var code: OpenRouterContracts1.Auth.Keys.Code { get }
            func create(_ request: OpenRouterContracts1.Auth.Keys.Request.Create) async throws(OpenRouter.Failure) -> OpenRouterContracts1.Auth.Keys.Reply.Create
        }
    }
}

extension OpenRouterContracts1.Auth.Keys: HTTP.Interface {}

extension OpenRouterContracts1.Auth.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/auth/keys"
        HTTP.Body.json(OpenRouterContracts1.Auth.Keys.Request.Create.self)
    }
}

extension OpenRouterContracts1.Auth.Keys {
    public enum Request {}
}

extension OpenRouterContracts1.Auth.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var codeChallengeMethod: OpenRouterContracts1.Auth.Keys.Request.Create.CodeChallengeMethod?
        public var codeVerifier: String?

        public init(code: String, codeChallengeMethod: OpenRouterContracts1.Auth.Keys.Request.Create.CodeChallengeMethod? = nil, codeVerifier: String? = nil) {
            self.code = code
            self.codeChallengeMethod = codeChallengeMethod
            self.codeVerifier = codeVerifier
        }
    }
}

extension OpenRouterContracts1.Auth.Keys {
    public enum Reply {}
}

extension OpenRouterContracts1.Auth.Keys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var userId: String?

        public init(key: String, userId: String? = nil) {
            self.key = key
            self.userId = userId
        }
    }
}

extension OpenRouterContracts1.Auth.Keys.Request.Create.CodeChallengeMethod {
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

extension OpenRouterContracts1.Auth.Keys.Request.Create {
    public enum CodeChallengeMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s256
        case plain
        case other(String)
    }
}
