public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routing: Routing.Interface, Sendable {
        public protocol Interface {
            var providerConfigs: OpenRouterContracts3.Routing.ProviderConfigs { get }
            var shadowRules: OpenRouterContracts3.Routing.ShadowRules { get }
        }
    }
}

extension OpenRouterContracts3.Routing: HTTP.Interface {}
