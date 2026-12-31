public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouterContracts1.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: OpenRouterContracts1.Containers.Files.Content { get }
            func list(containerId: String, _ query: OpenRouterContracts1.Containers.Files.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ContainerFileListResponse
            func get(containerId: String, fileId: String) async throws(OpenRouter.Failure) -> OpenRouter.ContainerFile
            func promote(containerId: String, fileId: String) async throws(OpenRouter.Failure) -> OpenRouter.FileResponse
        }
    }
}

extension OpenRouterContracts1.Containers.Files: HTTP.Interface {}

extension OpenRouterContracts1.Containers.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/containers"
        \.containerId
        "files"
        HTTP.Query.form(OpenRouterContracts1.Containers.Files.Request.ListQuery.self)
    }
}

extension OpenRouterContracts1.Containers.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/containers"
        \.containerId
        "files"
        \.fileId
    }
}

extension OpenRouterContracts1.Containers.Files.Promote: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/containers"
        \.containerId
        "files"
        \.fileId
        "promote"
    }
}

extension OpenRouterContracts1.Containers.Files {
    public enum Request {}
}

extension OpenRouterContracts1.Containers.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var after: String?

        public init(limit: Int64? = nil, after: String? = nil) {
            self.limit = limit
            self.after = after
        }
    }
}
