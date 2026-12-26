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

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeyTags: ApiKeyTags.Interface, Sendable {
        public protocol Interface {
            func list() async throws(OpenRouter.Failure) -> OpenRouter.ListApiKeyTagsResponse
            func create(_ request: OpenRouterContracts1.ApiKeyTags.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.ApiKeyTagResponse
            func get(key: String) async throws(OpenRouter.Failure) -> OpenRouter.ApiKeyTagResponse
            func update(key: String, _ request: OpenRouterContracts1.ApiKeyTags.Request.Update) async throws(OpenRouter.Failure) -> OpenRouter.ApiKeyTagResponse
            func delete(key: String) async throws(OpenRouter.Failure) -> OpenRouter.DeleteApiKeyTagResponse
        }
    }
}

extension OpenRouterContracts1.ApiKeyTags: HTTP.Interface {}

extension OpenRouterContracts1.ApiKeyTags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/api-key-tags"
    }
}

extension OpenRouterContracts1.ApiKeyTags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/api-key-tags"
        HTTP.Body.json(OpenRouterContracts1.ApiKeyTags.Request.Create.self)
    }
}

extension OpenRouterContracts1.ApiKeyTags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/api-key-tags"
        \.key
    }
}

extension OpenRouterContracts1.ApiKeyTags.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/api-key-tags"
        \.key
        HTTP.Body.json(OpenRouterContracts1.ApiKeyTags.Request.Update.self)
    }
}

extension OpenRouterContracts1.ApiKeyTags.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/api-key-tags"
        \.key
    }
}

extension OpenRouterContracts1.ApiKeyTags {
    public enum Request {}
}

extension OpenRouterContracts1.ApiKeyTags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var allowedValues: [String]?
        public var isValuesLocked: Bool?

        public init(key: String, allowedValues: [String]? = nil, isValuesLocked: Bool? = nil) {
            self.key = key
            self.allowedValues = allowedValues
            self.isValuesLocked = isValuesLocked
        }
    }
}

extension OpenRouterContracts1.ApiKeyTags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowedValues: [String]?
        public var isValuesLocked: Bool?

        public init(allowedValues: [String]? = nil, isValuesLocked: Bool? = nil) {
            self.allowedValues = allowedValues
            self.isValuesLocked = isValuesLocked
        }
    }
}
