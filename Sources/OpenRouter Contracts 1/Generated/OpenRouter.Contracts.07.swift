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
    public struct Extractions: Extractions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenRouterContracts1.Api.Alpha.Extractions.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.ExtractionsResponse
        }
    }
}

extension OpenRouterContracts1.Api.Alpha.Extractions: HTTP.Interface {}

extension OpenRouterContracts1.Api.Alpha.Extractions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/alpha/extractions"
        HTTP.Body.json(OpenRouterContracts1.Api.Alpha.Extractions.Request.Create.self)
    }
}

extension OpenRouterContracts1.Api.Alpha.Extractions {
    public enum Request {}
}

extension OpenRouterContracts1.Api.Alpha.Extractions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var fields: [String: OpenRouterContracts1.Api.Alpha.Extractions.Request.Create.Fields]
        public var model: String
        public var assets: [String: OpenRouter.ExtractionAsset]?
        public var provider: OpenRouter.ProviderPreferences?
        public var referenceDate: String?
        public var sessionId: String?
        public var state: String?
        public var trace: OpenRouter.TraceConfig?
        public var user: String?

        @inline(never)
        public init(
            fields: [String: OpenRouterContracts1.Api.Alpha.Extractions.Request.Create.Fields],
            model: String,
            assets: [String: OpenRouter.ExtractionAsset]? = nil,
            provider: OpenRouter.ProviderPreferences? = nil,
            referenceDate: String? = nil,
            sessionId: String? = nil,
            state: String? = nil,
            trace: OpenRouter.TraceConfig? = nil,
            user: String? = nil
        ) {
            self.fields = fields
            self.model = model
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

extension OpenRouterContracts1.Api.Alpha.Extractions.Request.Create.Fields {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("forecast") { return .extractionForecastField(try OpenRouter.ExtractionForecastField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("estimate") { return .extractionEstimateField(try OpenRouter.ExtractionEstimateField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("list") { return .extractionListField(try OpenRouter.ExtractionListField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .extractionTextField(try OpenRouter.ExtractionTextField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("number") { return .extractionNumberField(try OpenRouter.ExtractionNumberField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("date") { return .extractionDateField(try OpenRouter.ExtractionDateField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("time") { return .extractionTimeField(try OpenRouter.ExtractionTimeField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("datetime") { return .extractionDatetimeField(try OpenRouter.ExtractionDatetimeField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("duration") { return .extractionDurationField(try OpenRouter.ExtractionDurationField.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .extractionTextField(let value): try OpenRouter.ExtractionTextField.coder.json(value)
                case .extractionNumberField(let value): try OpenRouter.ExtractionNumberField.coder.json(value)
                case .extractionDateField(let value): try OpenRouter.ExtractionDateField.coder.json(value)
                case .extractionTimeField(let value): try OpenRouter.ExtractionTimeField.coder.json(value)
                case .extractionDatetimeField(let value): try OpenRouter.ExtractionDatetimeField.coder.json(value)
                case .extractionDurationField(let value): try OpenRouter.ExtractionDurationField.coder.json(value)
                case .extractionListField(let value): try OpenRouter.ExtractionListField.coder.json(value)
                case .extractionEstimateField(let value): try OpenRouter.ExtractionEstimateField.coder.json(value)
                case .extractionForecastField(let value): try OpenRouter.ExtractionForecastField.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts1.Api.Alpha.Extractions.Request.Create {
    public enum Fields: Hashable, Sendable, JSON.Coded {
        indirect case extractionTextField(OpenRouter.ExtractionTextField)
        indirect case extractionNumberField(OpenRouter.ExtractionNumberField)
        indirect case extractionDateField(OpenRouter.ExtractionDateField)
        indirect case extractionTimeField(OpenRouter.ExtractionTimeField)
        indirect case extractionDatetimeField(OpenRouter.ExtractionDatetimeField)
        indirect case extractionDurationField(OpenRouter.ExtractionDurationField)
        indirect case extractionListField(OpenRouter.ExtractionListField)
        indirect case extractionEstimateField(OpenRouter.ExtractionEstimateField)
        indirect case extractionForecastField(OpenRouter.ExtractionForecastField)
        case other(JSON)
    }
}
