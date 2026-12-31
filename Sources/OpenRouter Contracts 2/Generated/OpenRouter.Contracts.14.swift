public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts2.Guardrails.Policies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignments: Assignments.Interface, Sendable {
        public protocol Interface {
            var apiKeys: OpenRouterContracts2.Guardrails.Policies.Assignments.ApiKeys { get }
            var members: OpenRouterContracts2.Guardrails.Policies.Assignments.Members { get }
            var scimGroups: OpenRouterContracts2.Guardrails.Policies.Assignments.ScimGroups { get }
        }
    }
}

extension OpenRouterContracts2.Guardrails.Policies.Assignments: HTTP.Interface {}
