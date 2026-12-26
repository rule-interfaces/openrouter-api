public import OpenRouter_Types_1

extension OpenRouter.Path {
    public struct Workspace: Sendable {
        package let contract: OpenRouterContracts.API
        package let workspaceRef: String
    }
}

extension OpenRouter.Path {
    public func workspace(_ workspaceRef: String) -> OpenRouter.Path.Workspace { .init(contract: contract, workspaceRef: workspaceRef) }
}
