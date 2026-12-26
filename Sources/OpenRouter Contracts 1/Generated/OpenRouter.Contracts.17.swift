public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var keys: OpenRouterContracts1.Auth.Keys { get }
        }
    }
}

extension OpenRouterContracts1.Auth: HTTP.Interface {}
