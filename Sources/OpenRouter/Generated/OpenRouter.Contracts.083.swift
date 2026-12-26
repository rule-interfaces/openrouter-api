public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Guardrails.Item.Assignments {
    public struct Keys: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Guardrails.Item.Assignments {
    public var keys: OpenRouter.Path.Guardrails.Item.Assignments.Keys { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Guardrails.Item.Assignments.Keys {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ListKeyAssignmentsResponse {
        try await self.contract.guardrails.assignments.keys.list(id: self.id, OpenRouterContracts2.Guardrails.Assignments.Keys.Request.ListIdQuery(offset: offset, limit: limit))
    }

    public func create(keyHashes: [String]) async throws(OpenRouter.Failure) -> OpenRouter.BulkAssignKeysResponse {
        try await self.contract.guardrails.assignments.keys.create(id: self.id, OpenRouterContracts2.Guardrails.Assignments.Keys.Request.Create(keyHashes: keyHashes))
    }
}
