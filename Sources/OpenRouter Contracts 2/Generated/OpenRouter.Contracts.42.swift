public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var jwks: OpenRouterContracts2.Oauth.Jwks { get }
            var token: OpenRouterContracts2.Oauth.Token { get }
        }
    }
}

extension OpenRouterContracts2.Oauth: HTTP.Interface {}
