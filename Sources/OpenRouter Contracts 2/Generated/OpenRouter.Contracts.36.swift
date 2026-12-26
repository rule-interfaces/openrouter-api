public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts2.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoints: Endpoints.Interface, Sendable {
        public protocol Interface {
            func list(author: String, slug: String) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Models.Endpoints.Reply.List
        }
    }
}

extension OpenRouterContracts2.Models.Endpoints: HTTP.Interface {}

extension OpenRouterContracts2.Models.Endpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/models"
        \.author
        \.slug
        "endpoints"
    }
}

extension OpenRouterContracts2.Models.Endpoints {
    public enum Reply {}
}

extension OpenRouterContracts2.Models.Endpoints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ListEndpointsResponse

        public init(data: OpenRouter.ListEndpointsResponse) {
            self.data = data
        }
    }
}
