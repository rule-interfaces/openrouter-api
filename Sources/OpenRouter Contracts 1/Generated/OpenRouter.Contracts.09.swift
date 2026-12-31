public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Api: Api.Interface, Sendable {
        public protocol Interface {
            var alpha: OpenRouterContracts1.Api.Alpha { get }
        }
    }
}

extension OpenRouterContracts1.Api: HTTP.Interface {}
