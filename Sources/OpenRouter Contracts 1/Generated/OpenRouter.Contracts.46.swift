public import Byte
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import OpenRouter_Types

extension OpenRouterContracts1.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(fileId: String, _ query: OpenRouterContracts1.Files.Content.Request.GetQuery) async throws(OpenRouter.Failure) -> [Byte]
        }
    }
}

extension OpenRouterContracts1.Files.Content: HTTP.Interface {}

extension OpenRouterContracts1.Files.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/files"
        \.fileId
        "content"
        HTTP.Query.form(OpenRouterContracts1.Files.Content.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, OpenRouter.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: OpenRouter.Failure.refusal)
    }
}

extension OpenRouterContracts1.Files.Content {
    public enum Request {}
}

extension OpenRouterContracts1.Files.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var provider: OpenRouterContracts1.Files.Content.Request.GetQuery.Provider?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, provider: OpenRouterContracts1.Files.Content.Request.GetQuery.Provider? = nil) {
            self.workspaceId = workspaceId
            self.provider = provider
        }
    }
}

extension OpenRouterContracts1.Files.Content.Request.GetQuery.Provider {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Files.Content.Request.GetQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case openai
        case anthropic
    }
}
