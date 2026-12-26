public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vault: Vault.Interface, Sendable {
        public protocol Interface {
            var interns: OpenRouterContracts3.Vault.Interns { get }
            var secrets: OpenRouterContracts3.Vault.Secrets { get }
        }
    }
}

extension OpenRouterContracts3.Vault: HTTP.Interface {}
