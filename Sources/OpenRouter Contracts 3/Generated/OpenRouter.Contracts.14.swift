public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouterContracts3.Scim {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SyncJobs: SyncJobs.Interface, Sendable {
        public protocol Interface {
            func create() async throws(OpenRouter.Failure) -> HTTP.Reply.Message<OpenRouterContracts3.Scim.SyncJobs.Reply.CreateHeaders, OpenRouter.CreateScimSyncJobResponse>
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.GetScimSyncJobResponse
        }
    }
}

extension OpenRouterContracts3.Scim.SyncJobs: HTTP.Interface {}

extension OpenRouterContracts3.Scim.SyncJobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/scim/sync-jobs"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OpenRouterContracts3.Scim.SyncJobs.Reply.CreateHeaders>, HTTP.Reply.JSON<OpenRouter.CreateScimSyncJobResponse.Codec>>,
            OpenRouter.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(OpenRouterContracts3.Scim.SyncJobs.Reply.CreateHeaders.self), HTTP.Reply.JSON(OpenRouter.CreateScimSyncJobResponse.coder)),
            or: OpenRouter.Failure.refusal
        )
    }
}

extension OpenRouterContracts3.Scim.SyncJobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/scim/sync-jobs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension OpenRouterContracts3.Scim.SyncJobs {
    public enum Reply {}
}

extension OpenRouterContracts3.Scim.SyncJobs.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}

extension OpenRouterContracts3.Scim.SyncJobs.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenRouterContracts3.Scim.SyncJobs.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String

        public init(location: String) {
            self.location = location
        }
    }
}
