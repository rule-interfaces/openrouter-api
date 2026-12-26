public import Coder
public import IETF_RFC_9562
public import OpenRouter_Contracts_2
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Files {
    public struct Usage: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Files {
    public var usage: OpenRouter.Path.Files.Usage { .init(contract: contract) }
}

extension OpenRouter.Path.Files.Usage {
    public func get(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Files.Usage.Reply.Get {
        try await self.contract.files.usage.get(OpenRouterContracts2.Files.Usage.Request.GetQuery(workspaceId: workspaceId))
    }
}
