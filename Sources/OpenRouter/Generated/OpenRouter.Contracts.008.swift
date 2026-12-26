import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path.ApiKeyTags {
    public struct Item: Sendable {
        package let contract: OpenRouterContracts.API
        package let key: String
    }
}

extension OpenRouter.Path.ApiKeyTags {
    public func callAsFunction(_ key: String) -> OpenRouter.Path.ApiKeyTags.Item { .init(contract: contract, key: key) }
}

extension OpenRouter.Path.ApiKeyTags.Item {
    public func get() async throws(OpenRouter.Failure) -> OpenRouter.ApiKeyTagResponse { try await self.contract.apiKeyTags.get(key: self.key) }

    public func update(allowedValues: [String]? = nil, isValuesLocked: Bool? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ApiKeyTagResponse {
        try await self.contract.apiKeyTags.update(key: self.key, OpenRouterContracts1.ApiKeyTags.Request.Update(allowedValues: allowedValues, isValuesLocked: isValuesLocked))
    }

    public func delete() async throws(OpenRouter.Failure) -> OpenRouter.DeleteApiKeyTagResponse { try await self.contract.apiKeyTags.delete(key: self.key) }
}
