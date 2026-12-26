public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouterContracts2.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenRouter.Failure) -> OpenRouterContracts2.Organization.Settings.Reply.Get
            func update(_ request: OpenRouterContracts2.Organization.Settings.Request.Update) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Organization.Settings.Reply.Update
        }
    }
}

extension OpenRouterContracts2.Organization.Settings: HTTP.Interface {}

extension OpenRouterContracts2.Organization.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/organization/settings"
    }
}

extension OpenRouterContracts2.Organization.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/organization/settings"
        HTTP.Body.json(OpenRouterContracts2.Organization.Settings.Request.Update.self)
    }
}

extension OpenRouterContracts2.Organization.Settings {
    public enum Request {}
}

extension OpenRouterContracts2.Organization.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var apiKeyTagPolicy: OpenRouter.ApiKeyTagPolicyRequest?
        public var isFilteredModelCatalogEnabled: Bool?

        public init(apiKeyTagPolicy: OpenRouter.ApiKeyTagPolicyRequest? = nil, isFilteredModelCatalogEnabled: Bool? = nil) {
            self.apiKeyTagPolicy = apiKeyTagPolicy
            self.isFilteredModelCatalogEnabled = isFilteredModelCatalogEnabled
        }
    }
}

extension OpenRouterContracts2.Organization.Settings {
    public enum Reply {}
}

extension OpenRouterContracts2.Organization.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.OrganizationSettings

        public init(data: OpenRouter.OrganizationSettings) {
            self.data = data
        }
    }
}

extension OpenRouterContracts2.Organization.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.OrganizationSettings

        public init(data: OpenRouter.OrganizationSettings) {
            self.data = data
        }
    }
}
