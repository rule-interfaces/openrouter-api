public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var meta: OpenRouterContracts1.Analytics.Meta { get }
            var query: OpenRouterContracts1.Analytics.Query { get }
        }
    }
}

extension OpenRouterContracts1.Analytics: HTTP.Interface {}
