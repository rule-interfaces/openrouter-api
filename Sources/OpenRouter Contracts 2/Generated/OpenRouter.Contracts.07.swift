public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import OpenRouter_Types
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var content: OpenRouterContracts2.Files.Content { get }
            var usage: OpenRouterContracts2.Files.Usage { get }
            func list(_ query: OpenRouterContracts2.Files.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.FileListResponse
            func create(_ query: OpenRouterContracts2.Files.Request.CreateQuery, _ request: OpenRouterContracts2.Files.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.FileResponse
            func get(fileId: String, _ query: OpenRouterContracts2.Files.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouter.FileResponse
            func delete(fileId: String, _ query: OpenRouterContracts2.Files.Request.DeleteQuery) async throws(OpenRouter.Failure) -> OpenRouter.FileDeleteResponse
        }
    }
}

extension OpenRouterContracts2.Files: HTTP.Interface {}

extension OpenRouterContracts2.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/files"
        HTTP.Query.form(OpenRouterContracts2.Files.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/files"
        HTTP.Query.form(OpenRouterContracts2.Files.Request.CreateQuery.self)
        HTTP.Body.multipart(OpenRouterContracts2.Files.Request.Create.self)
    }
}

extension OpenRouterContracts2.Files.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/files/usage")
        "api/v1/files"
        \.fileId
        HTTP.Query.form(OpenRouterContracts2.Files.Request.GetQuery.self)
    }
}

extension OpenRouterContracts2.Files.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/files"
        \.fileId
        HTTP.Query.form(OpenRouterContracts2.Files.Request.DeleteQuery.self)
    }
}

extension OpenRouterContracts2.Files {
    public enum Request {}
}

extension OpenRouterContracts2.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var provider: OpenRouterContracts2.Files.Request.ListQuery.Provider?
        public var after: String?
        public var afterId: String?
        public var beforeId: String?
        public var order: OpenRouterContracts2.Files.Request.ListQuery.Order?

        public init(
            limit: Int64? = nil,
            cursor: String? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            provider: OpenRouterContracts2.Files.Request.ListQuery.Provider? = nil,
            after: String? = nil,
            afterId: String? = nil,
            beforeId: String? = nil,
            order: OpenRouterContracts2.Files.Request.ListQuery.Order? = nil
        ) {
            self.limit = limit
            self.cursor = cursor
            self.workspaceId = workspaceId
            self.provider = provider
            self.after = after
            self.afterId = afterId
            self.beforeId = beforeId
            self.order = order
        }
    }
}

extension OpenRouterContracts2.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var provider: OpenRouterContracts2.Files.Request.CreateQuery.Provider?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, provider: OpenRouterContracts2.Files.Request.CreateQuery.Provider? = nil) {
            self.workspaceId = workspaceId
            self.provider = provider
        }
    }
}

extension OpenRouterContracts2.Files.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File

        public init(file: HTTP.Body.Multipart.File) {
            self.file = file
        }
    }
}

extension OpenRouterContracts2.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var provider: OpenRouterContracts2.Files.Request.GetQuery.Provider?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, provider: OpenRouterContracts2.Files.Request.GetQuery.Provider? = nil) {
            self.workspaceId = workspaceId
            self.provider = provider
        }
    }
}

extension OpenRouterContracts2.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var provider: OpenRouterContracts2.Files.Request.DeleteQuery.Provider?

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, provider: OpenRouterContracts2.Files.Request.DeleteQuery.Provider? = nil) {
            self.workspaceId = workspaceId
            self.provider = provider
        }
    }
}

extension OpenRouterContracts2.Files.Request.ListQuery.Provider {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Files.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Files.Request.ListQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case openai
        case anthropic
    }
}

extension OpenRouterContracts2.Files.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension OpenRouterContracts2.Files.Request.CreateQuery.Provider {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Files.Request.CreateQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case openai
        case anthropic
    }
}

extension OpenRouterContracts2.Files.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension OpenRouterContracts2.Files.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}

extension OpenRouterContracts2.Files.Request.GetQuery.Provider {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Files.Request.GetQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case openai
        case anthropic
    }
}

extension OpenRouterContracts2.Files.Request.DeleteQuery.Provider {
    public var description: String { rawValue }
}

extension OpenRouterContracts2.Files.Request.DeleteQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case openai
        case anthropic
    }
}
