public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts2.Images.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoints: Endpoints.Interface, Sendable {
        public protocol Interface {
            func list(author: String, slug: String) async throws(OpenRouter.Failure) -> OpenRouter.ImageModelEndpointsResponse
        }
    }
}

extension OpenRouterContracts2.Images.Models.Endpoints: HTTP.Interface {}

extension OpenRouterContracts2.Images.Models.Endpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/images/models"
        \.author
        \.slug
        "endpoints"
    }
}
