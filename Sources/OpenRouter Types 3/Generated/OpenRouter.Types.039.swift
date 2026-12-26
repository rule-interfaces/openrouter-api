public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationSettings: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var isFilteredModelCatalogEnabled: Bool
        public var apiKeyTagPolicy: OpenRouter.ApiKeyTagPolicy?

        public init(id: String, isFilteredModelCatalogEnabled: Bool, apiKeyTagPolicy: OpenRouter.ApiKeyTagPolicy? = nil) {
            self.id = id
            self.isFilteredModelCatalogEnabled = isFilteredModelCatalogEnabled
            self.apiKeyTagPolicy = apiKeyTagPolicy
        }
    }
}
