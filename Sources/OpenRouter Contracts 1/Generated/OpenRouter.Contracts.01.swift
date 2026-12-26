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

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activity: Activity.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenRouterContracts1.Activity.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouter.ActivityResponse
        }
    }
}

extension OpenRouterContracts1.Activity: HTTP.Interface {}

extension OpenRouterContracts1.Activity.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/activity"
        HTTP.Query.form(OpenRouterContracts1.Activity.Request.GetQuery.self)
    }
}

extension OpenRouterContracts1.Activity {
    public enum Request {}
}

extension OpenRouterContracts1.Activity.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var date: String?
        public var apiKeyHash: String?
        public var userId: String?
        public var groupBy: String?
        public var workspaceId: String?

        public init(date: String? = nil, apiKeyHash: String? = nil, userId: String? = nil, groupBy: String? = nil, workspaceId: String? = nil) {
            self.date = date
            self.apiKeyHash = apiKeyHash
            self.userId = userId
            self.groupBy = groupBy
            self.workspaceId = workspaceId
        }
    }
}
