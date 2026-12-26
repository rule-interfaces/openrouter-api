public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouterContracts2.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jwks: Jwks.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenRouter.Failure) -> OpenRouter.OAuthJwks
        }
    }
}

extension OpenRouterContracts2.Oauth.Jwks: HTTP.Interface {}

extension OpenRouterContracts2.Oauth.Jwks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/oauth/jwks"
    }
}
