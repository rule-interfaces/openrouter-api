public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Containers: Containers.Interface, Sendable {
        public protocol Interface {
            var files: OpenRouterContracts1.Containers.Files { get }
        }
    }
}

extension OpenRouterContracts1.Containers: HTTP.Interface {}
