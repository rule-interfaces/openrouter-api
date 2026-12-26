public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts1.Credits {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Coinbase: Coinbase.Interface, Sendable {
        public protocol Interface {
            func create() async throws(OpenRouter.Failure)
        }
    }
}

extension OpenRouterContracts1.Credits.Coinbase: HTTP.Interface {}

extension OpenRouterContracts1.Credits.Coinbase.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/credits/coinbase"
    }
}
