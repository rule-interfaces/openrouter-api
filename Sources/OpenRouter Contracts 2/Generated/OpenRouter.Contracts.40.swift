public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organization: Organization.Interface, Sendable {
        public protocol Interface {
            var members: OpenRouterContracts2.Organization.Members { get }
            var settings: OpenRouterContracts2.Organization.Settings { get }
        }
    }
}

extension OpenRouterContracts2.Organization: HTTP.Interface {}
