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

extension OpenRouterContracts1.Batches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Results: Results.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: OpenRouterContracts1.Batches.Results.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.BatchResultsPageResponse
        }
    }
}

extension OpenRouterContracts1.Batches.Results: HTTP.Interface {}

extension OpenRouterContracts1.Batches.Results.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/batches"
        \.id
        "results"
        HTTP.Query.form(OpenRouterContracts1.Batches.Results.Request.ListQuery.self)
    }
}

extension OpenRouterContracts1.Batches.Results {
    public enum Request {}
}

extension OpenRouterContracts1.Batches.Results.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var cursor: String?

        public init(limit: Int64? = nil, cursor: String? = nil) {
            self.limit = limit
            self.cursor = cursor
        }
    }
}
