public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_4

extension OpenRouterContracts1.Api.Alpha {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Decisions: Decisions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenRouterContracts1.Api.Alpha.Decisions.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.DecisionsResponse
        }
    }
}

extension OpenRouterContracts1.Api.Alpha.Decisions: HTTP.Interface {}

extension OpenRouterContracts1.Api.Alpha.Decisions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/alpha/decisions"
        HTTP.Body.json(OpenRouterContracts1.Api.Alpha.Decisions.Request.Create.self)
    }
}

extension OpenRouterContracts1.Api.Alpha.Decisions {
    public enum Request {}
}

extension OpenRouterContracts1.Api.Alpha.Decisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var questions: [String: OpenRouterContracts1.Api.Alpha.Decisions.Request.Create.Questions]
        public var state: OpenRouterContracts1.Api.Alpha.Decisions.Request.Create.State
        public var assets: [String: OpenRouter.DecisionsImageAsset]?
        public var provider: OpenRouter.ProviderPreferences?
        public var sessionId: String?
        public var trace: OpenRouter.TraceConfig?
        public var user: String?

        @inline(never)
        public init(
            model: String,
            questions: [String: OpenRouterContracts1.Api.Alpha.Decisions.Request.Create.Questions],
            state: OpenRouterContracts1.Api.Alpha.Decisions.Request.Create.State,
            assets: [String: OpenRouter.DecisionsImageAsset]? = nil,
            provider: OpenRouter.ProviderPreferences? = nil,
            sessionId: String? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            user: String? = nil
        ) {
            self.model = model
            self.questions = questions
            self.state = state
            self.assets = assets
            self.provider = provider
            self.sessionId = sessionId
            self.trace = trace
            self.user = user
        }
    }
}

extension OpenRouterContracts1.Api.Alpha.Decisions.Request.Create.Questions {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("choice") { return .decisionsChoiceQuestion(try OpenRouter.DecisionsChoiceQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score") { return .decisionsScoreQuestion(try OpenRouter.DecisionsScoreQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("box") { return .decisionsBoxQuestion(try OpenRouter.DecisionsBoxQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multi_choice") { return .decisionsMultiChoiceQuestion(try OpenRouter.DecisionsMultiChoiceQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("noul") { return .decisionsNoulQuestion(try OpenRouter.DecisionsNoulQuestion.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .decisionsNoulQuestion(let value): try OpenRouter.DecisionsNoulQuestion.coder.json(value)
                case .decisionsChoiceQuestion(let value): try OpenRouter.DecisionsChoiceQuestion.coder.json(value)
                case .decisionsScoreQuestion(let value): try OpenRouter.DecisionsScoreQuestion.coder.json(value)
                case .decisionsBoxQuestion(let value): try OpenRouter.DecisionsBoxQuestion.coder.json(value)
                case .decisionsMultiChoiceQuestion(let value): try OpenRouter.DecisionsMultiChoiceQuestion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Api.Alpha.Decisions.Request.Create.State {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Api.Alpha.Decisions.Request.Create {
    public enum Questions: Hashable, Sendable, JSON.Coded {
        indirect case decisionsNoulQuestion(OpenRouter.DecisionsNoulQuestion)
        indirect case decisionsChoiceQuestion(OpenRouter.DecisionsChoiceQuestion)
        indirect case decisionsScoreQuestion(OpenRouter.DecisionsScoreQuestion)
        indirect case decisionsBoxQuestion(OpenRouter.DecisionsBoxQuestion)
        indirect case decisionsMultiChoiceQuestion(OpenRouter.DecisionsMultiChoiceQuestion)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Api.Alpha.Decisions.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}
