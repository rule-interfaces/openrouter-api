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
import JSON
import JSON_IETF_RFC_9562
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouterContracts2.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenRouterContracts2.Oauth.Token.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.TokenExchangeResponse
        }
    }
}

extension OpenRouterContracts2.Oauth.Token: HTTP.Interface {}

extension OpenRouterContracts2.Oauth.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/oauth/token"
        HTTP.Body.form(OpenRouterContracts2.Oauth.Token.Request.Create.self)
    }
}

extension OpenRouterContracts2.Oauth.Token {
    public enum Request {}
}

extension OpenRouterContracts2.Oauth.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct Create: Hashable, Sendable, Form.Coded {
        public let grantType: OpenRouterContracts2.Oauth.Token.Request.Create.GrantType
        public var subjectToken: String
        public let subjectTokenType: OpenRouterContracts2.Oauth.Token.Request.Create.SubjectTokenType
        public var federationPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var requestedTokenType: String?
        public var resource: String?
        public var scope: OpenRouterContracts2.Oauth.Token.Request.Create.Scope?

        public init(
            subjectToken: String,
            federationPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            requestedTokenType: String? = nil,
            resource: String? = nil,
            scope: OpenRouterContracts2.Oauth.Token.Request.Create.Scope? = nil
        ) {
            self.subjectToken = subjectToken
            self.federationPolicyId = federationPolicyId
            self.requestedTokenType = requestedTokenType
            self.resource = resource
            self.scope = scope
            self.grantType = .urnIetfParamsOauthGrantTypeTokenExchange
            self.subjectTokenType = .urnIetfParamsOauthTokenTypeJwt
        }

        private init(
            grantType: OpenRouterContracts2.Oauth.Token.Request.Create.GrantType,
            subjectToken: String,
            subjectTokenType: OpenRouterContracts2.Oauth.Token.Request.Create.SubjectTokenType,
            federationPolicyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            requestedTokenType: String?,
            resource: String?,
            scope: OpenRouterContracts2.Oauth.Token.Request.Create.Scope?
        ) {
            self.grantType = grantType
            self.subjectToken = subjectToken
            self.subjectTokenType = subjectTokenType
            self.federationPolicyId = federationPolicyId
            self.requestedTokenType = requestedTokenType
            self.resource = resource
            self.scope = scope
        }
    }
}

extension OpenRouterContracts2.Oauth.Token.Request.Create.GrantType {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Oauth.Token.Request.Create.Scope {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Oauth.Token.Request.Create.SubjectTokenType {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Oauth.Token.Request.Create {
    public enum GrantType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case urnIetfParamsOauthGrantTypeTokenExchange = "urn:ietf:params:oauth:grant-type:token-exchange"
    }
}

extension OpenRouterContracts2.Oauth.Token.Request.Create {
    public enum Scope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inference
        case management
    }
}

extension OpenRouterContracts2.Oauth.Token.Request.Create {
    public enum SubjectTokenType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case urnIetfParamsOauthTokenTypeJwt = "urn:ietf:params:oauth:token-type:jwt"
    }
}
