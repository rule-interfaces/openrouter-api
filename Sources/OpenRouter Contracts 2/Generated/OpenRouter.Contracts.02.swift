public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoints: Endpoints.Interface, Sendable {
        public protocol Interface {
            var zdr: OpenRouterContracts2.Endpoints.Zdr { get }
        }
    }
}

extension OpenRouterContracts2.Endpoints: HTTP.Interface {}
