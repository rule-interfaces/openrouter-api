public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts3.Vault {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Interns: Interns.Interface, Sendable {
        public protocol Interface {
            var connections: OpenRouterContracts3.Vault.Interns.Connections { get }
            var effectiveSecrets: OpenRouterContracts3.Vault.Interns.EffectiveSecrets { get }
            var secrets: OpenRouterContracts3.Vault.Interns.Secrets { get }
        }
    }
}

extension OpenRouterContracts3.Vault.Interns: HTTP.Interface {}
