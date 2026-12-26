public import Byte
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts3.Videos {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(jobId: String, _ query: OpenRouterContracts3.Videos.Content.Request.GetQuery) async throws(OpenRouter.Failure) -> [Byte]
        }
    }
}

extension OpenRouterContracts3.Videos.Content: HTTP.Interface {}

extension OpenRouterContracts3.Videos.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/videos"
        \.jobId
        "content"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "video/mp4"))
        HTTP.Query.form(OpenRouterContracts3.Videos.Content.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, OpenRouter.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "video", subtype: "mp4"), or: OpenRouter.Failure.refusal)
    }
}

extension OpenRouterContracts3.Videos.Content {
    public enum Request {}
}

extension OpenRouterContracts3.Videos.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var index: Int64?

        public init(index: Int64? = nil) {
            self.index = index
        }
    }
}
