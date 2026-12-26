public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts1.Credits.Purchases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Skill: Skill.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenRouter.Failure) -> String
        }
    }
}

extension OpenRouterContracts1.Credits.Purchases.Skill: HTTP.Interface {}

extension OpenRouterContracts1.Credits.Purchases.Skill.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/credits/purchases/SKILL.md"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, OpenRouter.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: OpenRouter.Failure.refusal)
    }
}
