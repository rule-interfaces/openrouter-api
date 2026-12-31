public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityFilterRulesConfigNullable: Hashable, Sendable, JSON.Coded {
        public var groups: [OpenRouter.ObservabilityFilterRuleGroup]
        public var enabled: Bool?

        public init(groups: [OpenRouter.ObservabilityFilterRuleGroup], enabled: Bool? = nil) {
            self.groups = groups
            self.enabled = enabled
        }
    }
}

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
