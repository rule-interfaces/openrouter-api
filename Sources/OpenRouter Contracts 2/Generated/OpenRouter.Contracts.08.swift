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

extension OpenRouterContracts2.Generation {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenRouterContracts2.Generation.Content.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouter.GenerationContentResponse
        }
    }
}

extension OpenRouterContracts2.Generation.Content: HTTP.Interface {}

extension OpenRouterContracts2.Generation.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/generation/content"
        HTTP.Query.form(OpenRouterContracts2.Generation.Content.Request.GetQuery.self)
    }
}

extension OpenRouterContracts2.Generation.Content {
    public enum Request {}
}

extension OpenRouterContracts2.Generation.Content.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
