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

extension OpenRouterContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Generation: Generation.Interface, Sendable {
        public protocol Interface {
            var content: OpenRouterContracts2.Generation.Content { get }
            var feedback: OpenRouterContracts2.Generation.Feedback { get }
            func get(_ query: OpenRouterContracts2.Generation.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouter.GenerationResponse
        }
    }
}

extension OpenRouterContracts2.Generation: HTTP.Interface {}

extension OpenRouterContracts2.Generation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/generation"
        HTTP.Query.form(OpenRouterContracts2.Generation.Request.GetQuery.self)
    }
}

extension OpenRouterContracts2.Generation {
    public enum Request {}
}

extension OpenRouterContracts2.Generation.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
