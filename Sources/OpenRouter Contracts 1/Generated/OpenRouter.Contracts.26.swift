public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Classifications: Classifications.Interface, Sendable {
        public protocol Interface {
            var task: OpenRouterContracts1.Classifications.Task { get }
        }
    }
}

extension OpenRouterContracts1.Classifications: HTTP.Interface {}
