public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1

extension OpenRouterContracts2.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenRouterContracts2.Files.Usage.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouterContracts2.Files.Usage.Reply.Get
        }
    }
}

extension OpenRouterContracts2.Files.Usage: HTTP.Interface {}

extension OpenRouterContracts2.Files.Usage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/files/usage"
        HTTP.Query.form(OpenRouterContracts2.Files.Usage.Request.GetQuery.self)
    }
}

extension OpenRouterContracts2.Files.Usage {
    public enum Request {}
}

extension OpenRouterContracts2.Files.Usage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Files.Usage {
    public enum Reply {}
}

extension OpenRouterContracts2.Files.Usage.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var usedBytes: Int64
        public var workspace: OpenRouterContracts2.Files.Usage.Reply.Get.Workspace
        public var limitBytes: Int64?

        public init(usedBytes: Int64, workspace: OpenRouterContracts2.Files.Usage.Reply.Get.Workspace, limitBytes: Int64? = nil) {
            self.usedBytes = usedBytes
            self.workspace = workspace
            self.limitBytes = limitBytes
        }
    }
}

extension OpenRouterContracts2.Files.Usage.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workspace: Hashable, Sendable, JSON.Coded {
        public var fileBytes: Int64
        public var sessionBytes: Int64
        public var workspaceId: String

        public init(fileBytes: Int64, sessionBytes: Int64, workspaceId: String) {
            self.fileBytes = fileBytes
            self.sessionBytes = sessionBytes
            self.workspaceId = workspaceId
        }
    }
}
