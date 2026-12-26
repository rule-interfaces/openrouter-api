import Coder_Macros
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
public import OpenRouter_Types_4

extension OpenRouterContracts1.Classifications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Task: Task.Interface, Sendable {
        public protocol Interface {
            func get(_ query: OpenRouterContracts1.Classifications.Task.Request.GetQuery) async throws(OpenRouter.Failure) -> OpenRouter.TaskClassificationResponse
        }
    }
}

extension OpenRouterContracts1.Classifications.Task: HTTP.Interface {}

extension OpenRouterContracts1.Classifications.Task.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/classifications/task"
        HTTP.Query.form(OpenRouterContracts1.Classifications.Task.Request.GetQuery.self)
    }
}

extension OpenRouterContracts1.Classifications.Task {
    public enum Request {}
}

extension OpenRouterContracts1.Classifications.Task.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Absent(OpenRouterContracts1.Classifications.Task.Request.GetQuery.Window._7D)
        public let window: OpenRouterContracts1.Classifications.Task.Request.GetQuery.Window

        public init() {
            self.window = ._7D
        }

        private init(window: OpenRouterContracts1.Classifications.Task.Request.GetQuery.Window) {
            self.window = window
        }
    }
}

extension OpenRouterContracts1.Classifications.Task.Request.GetQuery.Window {
    public var description: String { rawValue }
}

extension OpenRouterContracts1.Classifications.Task.Request.GetQuery {
    public enum Window: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _7D = "7d"
    }
}
