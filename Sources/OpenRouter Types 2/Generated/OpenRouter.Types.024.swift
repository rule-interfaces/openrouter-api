public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenExchangeResponse: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public var expiresIn: Int64
        public let issuedTokenType: OpenRouter.TokenExchangeResponse.IssuedTokenType
        public var scope: String
        public let tokenType: OpenRouter.TokenExchangeResponse.TokenType

        public init(accessToken: String, expiresIn: Int64, scope: String) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.scope = scope
            self.issuedTokenType = .urnIetfParamsOauthTokenTypeAccessToken
            self.tokenType = .bearer
        }

        private init(accessToken: String, expiresIn: Int64, issuedTokenType: OpenRouter.TokenExchangeResponse.IssuedTokenType, scope: String, tokenType: OpenRouter.TokenExchangeResponse.TokenType) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.issuedTokenType = issuedTokenType
            self.scope = scope
            self.tokenType = tokenType
        }
    }
}

extension OpenRouter.TokenExchangeResponse.IssuedTokenType {
    public var description: String { rawValue }
}

extension OpenRouter.TokenExchangeResponse.TokenType {
    public var description: String { rawValue }
}

extension OpenRouter.TokenExchangeResponse {
    public enum IssuedTokenType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urnIetfParamsOauthTokenTypeAccessToken = "urn:ietf:params:oauth:token-type:access_token"
    }
}

extension OpenRouter.TokenExchangeResponse {
    public enum TokenType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearer = "Bearer"
    }
}
