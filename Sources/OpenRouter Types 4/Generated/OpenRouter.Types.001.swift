public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionsResponse: Hashable, Sendable, JSON.Coded {
        public var answers: [String: OpenRouter.ExtractionsResponse.Answers]
        public var model: String
        public var usage: OpenRouter.ExtractionsUsage
        public var id: String?
        public var provider: String?
        public var stateText: String?
        public var truncated: Bool?

        public init(
            answers: [String: OpenRouter.ExtractionsResponse.Answers],
            model: String,
            usage: OpenRouter.ExtractionsUsage,
            id: String? = nil,
            provider: String? = nil,
            stateText: String? = nil,
            truncated: Bool? = nil
        ) {
            self.answers = answers
            self.model = model
            self.usage = usage
            self.id = id
            self.provider = provider
            self.stateText = stateText
            self.truncated = truncated
        }
    }
}

extension OpenRouter.ExtractionsResponse.Answers {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .extractionTextAnswer(try OpenRouter.ExtractionTextAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("number") { return .extractionNumberAnswer(try OpenRouter.ExtractionNumberAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("date") { return .extractionDateAnswer(try OpenRouter.ExtractionDateAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("time") { return .extractionTimeAnswer(try OpenRouter.ExtractionTimeAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("datetime") { return .extractionDatetimeAnswer(try OpenRouter.ExtractionDatetimeAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("duration") { return .extractionDurationAnswer(try OpenRouter.ExtractionDurationAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("list") { return .extractionListAnswer(try OpenRouter.ExtractionListAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("estimate") { return .extractionEstimateAnswer(try OpenRouter.ExtractionEstimateAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("forecast") { return .extractionForecastAnswer(try OpenRouter.ExtractionForecastAnswer.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .extractionTextAnswer(let value): try OpenRouter.ExtractionTextAnswer.coder.json(value)
                case .extractionNumberAnswer(let value): try OpenRouter.ExtractionNumberAnswer.coder.json(value)
                case .extractionDateAnswer(let value): try OpenRouter.ExtractionDateAnswer.coder.json(value)
                case .extractionTimeAnswer(let value): try OpenRouter.ExtractionTimeAnswer.coder.json(value)
                case .extractionDatetimeAnswer(let value): try OpenRouter.ExtractionDatetimeAnswer.coder.json(value)
                case .extractionDurationAnswer(let value): try OpenRouter.ExtractionDurationAnswer.coder.json(value)
                case .extractionListAnswer(let value): try OpenRouter.ExtractionListAnswer.coder.json(value)
                case .extractionEstimateAnswer(let value): try OpenRouter.ExtractionEstimateAnswer.coder.json(value)
                case .extractionForecastAnswer(let value): try OpenRouter.ExtractionForecastAnswer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ExtractionsResponse {
    public enum Answers: Hashable, Sendable, JSON.Coded {
        indirect case extractionTextAnswer(OpenRouter.ExtractionTextAnswer)
        indirect case extractionNumberAnswer(OpenRouter.ExtractionNumberAnswer)
        indirect case extractionDateAnswer(OpenRouter.ExtractionDateAnswer)
        indirect case extractionTimeAnswer(OpenRouter.ExtractionTimeAnswer)
        indirect case extractionDatetimeAnswer(OpenRouter.ExtractionDatetimeAnswer)
        indirect case extractionDurationAnswer(OpenRouter.ExtractionDurationAnswer)
        indirect case extractionListAnswer(OpenRouter.ExtractionListAnswer)
        indirect case extractionEstimateAnswer(OpenRouter.ExtractionEstimateAnswer)
        indirect case extractionForecastAnswer(OpenRouter.ExtractionForecastAnswer)
        case other(JSON)
    }
}
