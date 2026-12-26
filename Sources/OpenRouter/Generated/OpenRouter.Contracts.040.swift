import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouter.Path.Credits.Purchases {
    public struct Skill: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path.Credits.Purchases {
    public var skill: OpenRouter.Path.Credits.Purchases.Skill { .init(contract: contract) }
}

extension OpenRouter.Path.Credits.Purchases.Skill {
    public func get() async throws(OpenRouter.Failure) -> String { try await self.contract.credits.purchases.skill.get() }
}
