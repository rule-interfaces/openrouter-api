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

extension OpenRouterContracts1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SessionCost: SessionCost.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenRouterContracts1.Datasets.SessionCost.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouter.SessionCostResponse
        }
    }
}

extension OpenRouterContracts1.Datasets.SessionCost: HTTP.Interface {}

extension OpenRouterContracts1.Datasets.SessionCost.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/datasets/session-cost"
        HTTP.Query.form(OpenRouterContracts1.Datasets.SessionCost.Request.GetQuery.self)
    }
}

extension OpenRouterContracts1.Datasets.SessionCost {
    public enum Request {}
}

extension OpenRouterContracts1.Datasets.SessionCost.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var appSlug: String?
        public var model: String?
        public var turnRange: OpenRouterContracts1.Datasets.SessionCost.Request.GetQuery.TurnRange?
        public var limit: Int64?
        public var offset: Int64?

        public init(appSlug: String? = nil, model: String? = nil, turnRange: OpenRouterContracts1.Datasets.SessionCost.Request.GetQuery.TurnRange? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.appSlug = appSlug
            self.model = model
            self.turnRange = turnRange
            self.limit = limit
            self.offset = offset
        }
    }
}

extension OpenRouterContracts1.Datasets.SessionCost.Request.GetQuery.TurnRange {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Datasets.SessionCost.Request.GetQuery {
    public enum TurnRange: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _1Turn = "1-turn"
        case _29Turns = "2-9-turns"
        case _1049Turns = "10-49-turns"
        case _50PlusTurns = "50-plus-turns"
    }
}
