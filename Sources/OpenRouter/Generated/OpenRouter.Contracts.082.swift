public import Coder
public import IETF_RFC_9562
public import OpenRouter_Types

extension OpenRouter.Path.Guardrails.Item {
    public struct Assignments: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Guardrails.Item {
    public var assignments: OpenRouter.Path.Guardrails.Item.Assignments { .init(contract: contract, id: id) }
}
