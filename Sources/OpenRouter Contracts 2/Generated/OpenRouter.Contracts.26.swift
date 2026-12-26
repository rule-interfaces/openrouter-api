public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts2.Guardrails {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Policies: Policies.Interface, Sendable {
        public protocol Interface {
            var account: OpenRouterContracts2.Guardrails.Policies.Account { get }
            var assignments: OpenRouterContracts2.Guardrails.Policies.Assignments { get }
            var budget: OpenRouterContracts2.Guardrails.Policies.Budget { get }
            var capacity: OpenRouterContracts2.Guardrails.Policies.Capacity { get }
            var modelAvailability: OpenRouterContracts2.Guardrails.Policies.ModelAvailability { get }
            var moderation: OpenRouterContracts2.Guardrails.Policies.Moderation { get }
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies: HTTP.Interface {}
