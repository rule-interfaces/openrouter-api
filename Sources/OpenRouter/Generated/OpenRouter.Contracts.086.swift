public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Guardrails.Item.Assignments.Members {
    public struct Remove: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Guardrails.Item.Assignments.Members {
    public var remove: OpenRouter.Path.Guardrails.Item.Assignments.Members.Remove { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Guardrails.Item.Assignments.Members.Remove {
    public func create(memberUserIds: [String]) async throws(OpenRouter.Failure) -> OpenRouter.BulkUnassignMembersResponse {
        try await self.contract.guardrails.assignments.members.remove.create(id: self.id, OpenRouterContracts2.Guardrails.Assignments.Members.Remove.Request.Create(memberUserIds: memberUserIds))
    }
}
