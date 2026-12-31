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
public import OpenRouter_Types_4

extension OpenRouterContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tools: Tools.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts3.Tools.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListToolsResponse
            func get(name: String) async throws(OpenRouter.Failure) -> OpenRouter.GetToolResponse
        }
    }
}

extension OpenRouterContracts3.Tools: HTTP.Interface {}

extension OpenRouterContracts3.Tools.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/tools"
        HTTP.Query.form(OpenRouterContracts3.Tools.Request.ListQuery.self)
    }
}

extension OpenRouterContracts3.Tools.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/tools"
        \.name
    }
}

extension OpenRouterContracts3.Tools {
    public enum Request {}
}

extension OpenRouterContracts3.Tools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var apiFormat: OpenRouterContracts3.Tools.Request.ListQuery.ApiFormat?

        public init(offset: Int64? = nil, limit: Int64? = nil, apiFormat: OpenRouterContracts3.Tools.Request.ListQuery.ApiFormat? = nil) {
            self.offset = offset
            self.limit = limit
            self.apiFormat = apiFormat
        }
    }
}

extension OpenRouterContracts3.Tools.Request.ListQuery.ApiFormat {
    public var description: String { rawValue }
}

extension OpenRouterContracts3.Tools.Request.ListQuery {
    public enum ApiFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case responses
        case chatCompletions = "chat-completions"
        case anthropicMessages = "anthropic-messages"
    }
}
