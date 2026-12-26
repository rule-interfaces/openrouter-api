public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenRouterContracts2.Guardrails {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Assignments: Assignments.Interface, Sendable {
        public protocol Interface {
            var keys: OpenRouterContracts2.Guardrails.Assignments.Keys { get }
            var members: OpenRouterContracts2.Guardrails.Assignments.Members { get }
        }
    }
}

extension OpenRouterContracts2.Guardrails.Assignments: HTTP.Interface {}
