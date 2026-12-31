public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoints: Endpoints.Interface, Sendable {
        public protocol Interface {
            var zdr: OpenRouterContracts1.Endpoints.Zdr { get }
        }
    }
}

extension OpenRouterContracts1.Endpoints: HTTP.Interface {}
