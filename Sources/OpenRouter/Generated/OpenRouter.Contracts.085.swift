public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Guardrails.Item.Assignments {
    public struct Members: Sendable {
        package let contract: OpenRouterContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension OpenRouter.Path.Guardrails.Item.Assignments {
    public var members: OpenRouter.Path.Guardrails.Item.Assignments.Members { .init(contract: contract, id: id) }
}

extension OpenRouter.Path.Guardrails.Item.Assignments.Members {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ListMemberAssignmentsResponse {
        try await self.contract.guardrails.assignments.members.list(id: self.id, OpenRouterContracts2.Guardrails.Assignments.Members.Request.ListIdQuery(offset: offset, limit: limit))
    }

    public func create(memberUserIds: [String]) async throws(OpenRouter.Failure) -> OpenRouter.BulkAssignMembersResponse {
        try await self.contract.guardrails.assignments.members.create(id: self.id, OpenRouterContracts2.Guardrails.Assignments.Members.Request.Create(memberUserIds: memberUserIds))
    }
}
