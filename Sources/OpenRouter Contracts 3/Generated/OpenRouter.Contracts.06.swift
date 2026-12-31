public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_2

extension OpenRouterContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrivateProviders: PrivateProviders.Interface, Sendable {
        public protocol Interface {
            func list() async throws(OpenRouter.Failure) -> OpenRouterContracts3.PrivateProviders.Reply.List
            func create(_ request: OpenRouterContracts3.PrivateProviders.Request.Create) async throws(OpenRouter.Failure) -> OpenRouterContracts3.PrivateProviders.Reply.Create
            func get(slug: String) async throws(OpenRouter.Failure) -> OpenRouterContracts3.PrivateProviders.Reply.Get
            func update(slug: String, _ request: OpenRouterContracts3.PrivateProviders.Request.Update) async throws(OpenRouter.Failure) -> OpenRouterContracts3.PrivateProviders.Reply.Update
            func delete(slug: String) async throws(OpenRouter.Failure) -> OpenRouterContracts3.PrivateProviders.Reply.Delete
        }
    }
}

extension OpenRouterContracts3.PrivateProviders: HTTP.Interface {}

extension OpenRouterContracts3.PrivateProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/private-providers"
    }
}

extension OpenRouterContracts3.PrivateProviders.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/private-providers"
        HTTP.Body.json(OpenRouterContracts3.PrivateProviders.Request.Create.self)
    }
}

extension OpenRouterContracts3.PrivateProviders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/private-providers"
        \.slug
    }
}

extension OpenRouterContracts3.PrivateProviders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/private-providers"
        \.slug
        HTTP.Body.json(OpenRouterContracts3.PrivateProviders.Request.Update.self)
    }
}

extension OpenRouterContracts3.PrivateProviders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/private-providers"
        \.slug
    }
}

extension OpenRouterContracts3.PrivateProviders {
    public enum Request {}
}

extension OpenRouterContracts3.PrivateProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var baseUrl: String?
        public var displayName: String?
        public var extraUpstreamHeaders: [String: String]?
        public var slug: String?

        public init(name: String, baseUrl: String? = nil, displayName: String? = nil, extraUpstreamHeaders: [String: String]? = nil, slug: String? = nil) {
            self.name = name
            self.baseUrl = baseUrl
            self.displayName = displayName
            self.extraUpstreamHeaders = extraUpstreamHeaders
            self.slug = slug
        }
    }
}

extension OpenRouterContracts3.PrivateProviders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var baseUrl: String?
        public var displayName: String?
        public var extraUpstreamHeaders: [String: String]?

        public init(baseUrl: String? = nil, displayName: String? = nil, extraUpstreamHeaders: [String: String]? = nil) {
            self.baseUrl = baseUrl
            self.displayName = displayName
            self.extraUpstreamHeaders = extraUpstreamHeaders
        }
    }
}

extension OpenRouterContracts3.PrivateProviders {
    public enum Reply {}
}

extension OpenRouterContracts3.PrivateProviders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.PrivateProvider]

        public init(data: [OpenRouter.PrivateProvider]) {
            self.data = data
        }
    }
}

extension OpenRouterContracts3.PrivateProviders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.PrivateProvider

        public init(data: OpenRouter.PrivateProvider) {
            self.data = data
        }
    }
}

extension OpenRouterContracts3.PrivateProviders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.PrivateProvider

        public init(data: OpenRouter.PrivateProvider) {
            self.data = data
        }
    }
}

extension OpenRouterContracts3.PrivateProviders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.PrivateProvider

        public init(data: OpenRouter.PrivateProvider) {
            self.data = data
        }
    }
}

extension OpenRouterContracts3.PrivateProviders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouterContracts3.PrivateProviders.Reply.Delete.Data

        public init(data: OpenRouterContracts3.PrivateProviders.Reply.Delete.Data) {
            self.data = data
        }
    }
}

extension OpenRouterContracts3.PrivateProviders.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var slug: String

        public init(slug: String) {
            self.slug = slug
        }
    }
}
