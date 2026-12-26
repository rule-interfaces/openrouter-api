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

extension OpenRouterContracts1.Embeddings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Models: Models.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts1.Embeddings.Models.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.EmbeddingsModelsListResponse
        }
    }
}

extension OpenRouterContracts1.Embeddings.Models: HTTP.Interface {}

extension OpenRouterContracts1.Embeddings.Models.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/embeddings/models"
        HTTP.Query.form(OpenRouterContracts1.Embeddings.Models.Request.ListQuery.self)
    }
}

extension OpenRouterContracts1.Embeddings.Models {
    public enum Request {}
}

extension OpenRouterContracts1.Embeddings.Models.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?

        public init(offset: Int64? = nil, limit: Int64? = nil) {
            self.offset = offset
            self.limit = limit
        }
    }
}
