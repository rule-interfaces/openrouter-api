public import Byte
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts1.Containers.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(containerId: String, fileId: String) async throws(OpenRouter.Failure) -> [Byte]
        }
    }
}

extension OpenRouterContracts1.Containers.Files.Content: HTTP.Interface {}

extension OpenRouterContracts1.Containers.Files.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/containers"
        \.containerId
        "files"
        \.fileId
        "content"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, OpenRouter.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: OpenRouter.Failure.refusal)
    }
}
