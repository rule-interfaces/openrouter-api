public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Observability: Observability.Interface, Sendable {
        public protocol Interface {
            var destinations: OpenRouterContracts2.Observability.Destinations { get }
        }
    }
}

extension OpenRouterContracts2.Observability: HTTP.Interface {}
