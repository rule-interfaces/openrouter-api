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
public import OpenRouter_Types_2

extension OpenRouterContracts2.Models {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenRouterContracts2.Models.Count.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouter.ModelsCountResponse
        }
    }
}

extension OpenRouterContracts2.Models.Count: HTTP.Interface {}

extension OpenRouterContracts2.Models.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/models/count"
        HTTP.Query.form(OpenRouterContracts2.Models.Count.Request.GetQuery.self)
    }
}

extension OpenRouterContracts2.Models.Count {
    public enum Request {}
}

extension OpenRouterContracts2.Models.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var outputModalities: String?

        public init(outputModalities: String? = nil) {
            self.outputModalities = outputModalities
        }
    }
}
