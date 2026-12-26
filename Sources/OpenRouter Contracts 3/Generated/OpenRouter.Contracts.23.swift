public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouterContracts3.Vault {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts3.Vault.Secrets.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.VaultSecretListResponse
            func replace(name: String, _ request: OpenRouterContracts3.Vault.Secrets.Request.Replace) async throws(OpenRouter.Failure) -> OpenRouter.VaultSecretResponse
            func delete(name: String) async throws(OpenRouter.Failure)
        }
    }
}

extension OpenRouterContracts3.Vault.Secrets: HTTP.Interface {}

extension OpenRouterContracts3.Vault.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/vault/secrets"
        HTTP.Query.form(OpenRouterContracts3.Vault.Secrets.Request.ListQuery.self)
    }
}

extension OpenRouterContracts3.Vault.Secrets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/vault/secrets"
        \.name
        HTTP.Body.json(OpenRouterContracts3.Vault.Secrets.Request.Replace.self)
    }
}

extension OpenRouterContracts3.Vault.Secrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/vault/secrets"
        \.name
    }
}

extension OpenRouterContracts3.Vault.Secrets {
    public enum Request {}
}

extension OpenRouterContracts3.Vault.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension OpenRouterContracts3.Vault.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var hosts: [String]
        public var value: String

        public init(hosts: [String], value: String) {
            self.hosts = hosts
            self.value = value
        }
    }
}
