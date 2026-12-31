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

extension OpenRouterContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Decisions: Decisions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenRouterContracts1.Decisions.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.DecisionsV1Response
        }
    }
}

extension OpenRouterContracts1.Decisions: HTTP.Interface {}

extension OpenRouterContracts1.Decisions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/decisions"
        HTTP.Body.json(OpenRouterContracts1.Decisions.Request.Create.self)
    }
}

extension OpenRouterContracts1.Decisions {
    public enum Request {}
}

extension OpenRouterContracts1.Decisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var questions: [String: OpenRouterContracts1.Decisions.Request.Create.Questions]
        public var assets: [String: OpenRouter.ExtractionAsset]?
        public var provider: OpenRouter.ProviderPreferences?
        public var referenceDate: String?
        public var sessionId: String?
        public var state: OpenRouterContracts1.Decisions.Request.Create.State?
        public var trace: OpenRouter.TraceConfig?
        public var user: String?

        @inline(never)
        public init(
            model: String,
            questions: [String: OpenRouterContracts1.Decisions.Request.Create.Questions],
            assets: [String: OpenRouter.ExtractionAsset]? = nil,
            provider: OpenRouter.ProviderPreferences? = nil,
            referenceDate: String? = nil,
            sessionId: String? = nil,
            state: OpenRouterContracts1.Decisions.Request.Create.State? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            user: String? = nil
        ) {
            self.model = model
            self.questions = questions
            self.assets = assets
            self.provider = provider
            self.referenceDate = referenceDate
            self.sessionId = sessionId
            self.state = state
            self.trace = trace
            self.user = user
        }
    }
}

extension OpenRouterContracts1.Decisions.Request.Create.Questions {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("choice") { return .decisionsChoiceQuestion(try OpenRouter.DecisionsChoiceQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score") { return .decisionsScoreQuestion(try OpenRouter.DecisionsScoreQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("box") { return .decisionsBoxQuestion(try OpenRouter.DecisionsBoxQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multi_choice") { return .decisionsMultiChoiceQuestion(try OpenRouter.DecisionsMultiChoiceQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_estimate") {
                    return .decisionsV1ExtractEstimateQuestion(try OpenRouter.DecisionsV1ExtractEstimateQuestion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("extract_forecast") {
                    return .decisionsV1ExtractForecastQuestion(try OpenRouter.DecisionsV1ExtractForecastQuestion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("noul") { return .decisionsNoulQuestion(try OpenRouter.DecisionsNoulQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("predicate") { return .decisionsV1PredicateQuestion(try OpenRouter.DecisionsV1PredicateQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_text") { return .decisionsV1ExtractTextQuestion(try OpenRouter.DecisionsV1ExtractTextQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_number") { return .decisionsV1ExtractNumberQuestion(try OpenRouter.DecisionsV1ExtractNumberQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_date") { return .decisionsV1ExtractDateQuestion(try OpenRouter.DecisionsV1ExtractDateQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_time") { return .decisionsV1ExtractTimeQuestion(try OpenRouter.DecisionsV1ExtractTimeQuestion.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_datetime") {
                    return .decisionsV1ExtractDatetimeQuestion(try OpenRouter.DecisionsV1ExtractDatetimeQuestion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("extract_duration") {
                    return .decisionsV1ExtractDurationQuestion(try OpenRouter.DecisionsV1ExtractDurationQuestion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("multi_extract_text") {
                    return .decisionsV1MultiExtractTextQuestion(try OpenRouter.DecisionsV1MultiExtractTextQuestion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("multi_extract_number") {
                    return .decisionsV1MultiExtractNumberQuestion(try OpenRouter.DecisionsV1MultiExtractNumberQuestion.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("multi_extract_date") {
                    return .decisionsV1MultiExtractDateQuestion(try OpenRouter.DecisionsV1MultiExtractDateQuestion.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .decisionsNoulQuestion(let value): try OpenRouter.DecisionsNoulQuestion.coder.json(value)
                case .decisionsV1PredicateQuestion(let value): try OpenRouter.DecisionsV1PredicateQuestion.coder.json(value)
                case .decisionsChoiceQuestion(let value): try OpenRouter.DecisionsChoiceQuestion.coder.json(value)
                case .decisionsScoreQuestion(let value): try OpenRouter.DecisionsScoreQuestion.coder.json(value)
                case .decisionsBoxQuestion(let value): try OpenRouter.DecisionsBoxQuestion.coder.json(value)
                case .decisionsMultiChoiceQuestion(let value): try OpenRouter.DecisionsMultiChoiceQuestion.coder.json(value)
                case .decisionsV1ExtractTextQuestion(let value): try OpenRouter.DecisionsV1ExtractTextQuestion.coder.json(value)
                case .decisionsV1ExtractNumberQuestion(let value): try OpenRouter.DecisionsV1ExtractNumberQuestion.coder.json(value)
                case .decisionsV1ExtractDateQuestion(let value): try OpenRouter.DecisionsV1ExtractDateQuestion.coder.json(value)
                case .decisionsV1ExtractTimeQuestion(let value): try OpenRouter.DecisionsV1ExtractTimeQuestion.coder.json(value)
                case .decisionsV1ExtractDatetimeQuestion(let value): try OpenRouter.DecisionsV1ExtractDatetimeQuestion.coder.json(value)
                case .decisionsV1ExtractDurationQuestion(let value): try OpenRouter.DecisionsV1ExtractDurationQuestion.coder.json(value)
                case .decisionsV1ExtractEstimateQuestion(let value): try OpenRouter.DecisionsV1ExtractEstimateQuestion.coder.json(value)
                case .decisionsV1MultiExtractTextQuestion(let value): try OpenRouter.DecisionsV1MultiExtractTextQuestion.coder.json(value)
                case .decisionsV1MultiExtractNumberQuestion(let value): try OpenRouter.DecisionsV1MultiExtractNumberQuestion.coder.json(value)
                case .decisionsV1MultiExtractDateQuestion(let value): try OpenRouter.DecisionsV1MultiExtractDateQuestion.coder.json(value)
                case .decisionsV1ExtractForecastQuestion(let value): try OpenRouter.DecisionsV1ExtractForecastQuestion.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Decisions.Request.Create.State {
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

extension OpenRouterContracts1.Decisions.Request.Create {
    public enum Questions: Hashable, Sendable, JSON.Coded {
        indirect case decisionsNoulQuestion(OpenRouter.DecisionsNoulQuestion)
        indirect case decisionsV1PredicateQuestion(OpenRouter.DecisionsV1PredicateQuestion)
        indirect case decisionsChoiceQuestion(OpenRouter.DecisionsChoiceQuestion)
        indirect case decisionsScoreQuestion(OpenRouter.DecisionsScoreQuestion)
        indirect case decisionsBoxQuestion(OpenRouter.DecisionsBoxQuestion)
        indirect case decisionsMultiChoiceQuestion(OpenRouter.DecisionsMultiChoiceQuestion)
        indirect case decisionsV1ExtractTextQuestion(OpenRouter.DecisionsV1ExtractTextQuestion)
        indirect case decisionsV1ExtractNumberQuestion(OpenRouter.DecisionsV1ExtractNumberQuestion)
        indirect case decisionsV1ExtractDateQuestion(OpenRouter.DecisionsV1ExtractDateQuestion)
        indirect case decisionsV1ExtractTimeQuestion(OpenRouter.DecisionsV1ExtractTimeQuestion)
        indirect case decisionsV1ExtractDatetimeQuestion(OpenRouter.DecisionsV1ExtractDatetimeQuestion)
        indirect case decisionsV1ExtractDurationQuestion(OpenRouter.DecisionsV1ExtractDurationQuestion)
        indirect case decisionsV1ExtractEstimateQuestion(OpenRouter.DecisionsV1ExtractEstimateQuestion)
        indirect case decisionsV1MultiExtractTextQuestion(OpenRouter.DecisionsV1MultiExtractTextQuestion)
        indirect case decisionsV1MultiExtractNumberQuestion(OpenRouter.DecisionsV1MultiExtractNumberQuestion)
        indirect case decisionsV1MultiExtractDateQuestion(OpenRouter.DecisionsV1MultiExtractDateQuestion)
        indirect case decisionsV1ExtractForecastQuestion(OpenRouter.DecisionsV1ExtractForecastQuestion)
        case other(JSON)
    }
}

extension OpenRouterContracts1.Decisions.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}
