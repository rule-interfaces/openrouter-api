import OpenRouter_Contracts_1
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter.Path {
    public struct ApiKeyTags: Sendable {
        package let contract: OpenRouterContracts.API
    }
}

extension OpenRouter.Path {
    public var apiKeyTags: OpenRouter.Path.ApiKeyTags { .init(contract: contract) }
}

extension OpenRouter.Path.ApiKeyTags {
    public func list() async throws(OpenRouter.Failure) -> OpenRouter.ListApiKeyTagsResponse { try await self.contract.apiKeyTags.list() }

    public func create(key: String, allowedValues: [String]? = nil, isValuesLocked: Bool? = nil) async throws(OpenRouter.Failure) -> OpenRouter.ApiKeyTagResponse {
        try await self.contract.apiKeyTags.create(OpenRouterContracts1.ApiKeyTags.Request.Create(key: key, allowedValues: allowedValues, isValuesLocked: isValuesLocked))
    }
}
