public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Guardrails.Item.Assignments.Keys {
    public struct Remove: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Guardrails.Item.Assignments.Keys {
    public var remove: OpenRouter.Path.Guardrails.Item.Assignments.Keys.Remove { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Guardrails.Item.Assignments.Keys.Remove {
    public func create(keyHashes: [String]) async throws(OpenRouter.Failure) -> OpenRouter.BulkUnassignKeysResponse {
        try await self.contract.guardrails.assignments.keys.remove.create(id: self.id, OpenRouterContracts2.Guardrails.Assignments.Keys.Remove.Request.Create(keyHashes: keyHashes))
    }
}
