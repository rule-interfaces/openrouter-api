public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouterContracts2.Endpoints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Zdr: Zdr.Interface, Sendable {
        public protocol Interface {
            func list() async throws(OpenRouter.Failure) -> OpenRouterContracts2.Endpoints.Zdr.Reply.List
        }
    }
}

extension OpenRouterContracts2.Endpoints.Zdr: HTTP.Interface {}

extension OpenRouterContracts2.Endpoints.Zdr.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/endpoints/zdr"
    }
}

extension OpenRouterContracts2.Endpoints.Zdr {
    public enum Reply {}
}

extension OpenRouterContracts2.Endpoints.Zdr.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.PublicZdrEndpoint]

        public init(data: [OpenRouter.PublicZdrEndpoint]) {
            self.data = data
        }
    }
}
