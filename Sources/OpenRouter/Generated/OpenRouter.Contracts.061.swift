public import Coder
public import IETF_RFC_9562
import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.Guardrails.Assignments {
    public struct Members: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Guardrails.Assignments {
    public var members: OpenRouter.Path.Guardrails.Assignments.Members { .init(contract: contract) }
}

extension OpenRouter.Path.Guardrails.Assignments.Members {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(OpenRouter.Failure) -> OpenRouter.ListMemberAssignmentsResponse {
        try await self.contract.guardrails.assignments.members.list(OpenRouterContracts2.Guardrails.Assignments.Members.Request.ListQuery(offset: offset, limit: limit, workspaceId: workspaceId))
    }
}
