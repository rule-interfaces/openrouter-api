public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ModelDetails: ModelDetails.Interface, Sendable {
        public protocol Interface {
            func get(author: String, slug: String) async throws(OpenRouter.Failure) -> OpenRouter.ModelResponse
        }
    }
}

extension OpenRouterContracts2.ModelDetails: HTTP.Interface {}

extension OpenRouterContracts2.ModelDetails.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/model"
        \.author
        \.slug
    }
}
