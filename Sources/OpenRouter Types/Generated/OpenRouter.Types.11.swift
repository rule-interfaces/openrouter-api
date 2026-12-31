public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsV1Response: Hashable, Sendable, JSON.Coded {
        public var answers: [String: OpenRouter.DecisionsV1Response.Answers]
        public var model: String
        public var usage: OpenRouter.DecisionsV1Response.Usage
        public var annotations: [OpenRouter.DecisionsUrlCitationAnnotation]?
        public var id: String?
        public var provider: String?
        public var stateText: String?
        public var truncated: Bool?

        public init(
            answers: [String: OpenRouter.DecisionsV1Response.Answers],
            model: String,
            usage: OpenRouter.DecisionsV1Response.Usage,
            annotations: [OpenRouter.DecisionsUrlCitationAnnotation]? = nil,
            id: String? = nil,
            provider: String? = nil,
            stateText: String? = nil,
            truncated: Bool? = nil
        ) {
            self.answers = answers
            self.model = model
            self.usage = usage
            self.annotations = annotations
            self.id = id
            self.provider = provider
            self.stateText = stateText
            self.truncated = truncated
        }
    }
}

extension OpenRouter.DecisionsV1Response.Answers {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("noul") { return .decisionsNoulAnswer(try OpenRouter.DecisionsNoulAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("choice") { return .decisionsChoiceAnswer(try OpenRouter.DecisionsChoiceAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score") { return .decisionsScoreAnswer(try OpenRouter.DecisionsScoreAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("box") { return .decisionsBoxAnswer(try OpenRouter.DecisionsBoxAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multi_choice") { return .decisionsMultiChoiceAnswer(try OpenRouter.DecisionsMultiChoiceAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .decisionsRefusalAnswer(try OpenRouter.DecisionsRefusalAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_text") { return .decisionsV1ExtractTextAnswer(try OpenRouter.DecisionsV1ExtractTextAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_number") { return .decisionsV1ExtractNumberAnswer(try OpenRouter.DecisionsV1ExtractNumberAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_date") { return .decisionsV1ExtractDateAnswer(try OpenRouter.DecisionsV1ExtractDateAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_time") { return .decisionsV1ExtractTimeAnswer(try OpenRouter.DecisionsV1ExtractTimeAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_datetime") { return .decisionsV1ExtractDatetimeAnswer(try OpenRouter.DecisionsV1ExtractDatetimeAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_duration") { return .decisionsV1ExtractDurationAnswer(try OpenRouter.DecisionsV1ExtractDurationAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_estimate") { return .decisionsV1ExtractEstimateAnswer(try OpenRouter.DecisionsV1ExtractEstimateAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("extract_forecast") { return .decisionsV1ExtractForecastAnswer(try OpenRouter.DecisionsV1ExtractForecastAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multi_extract_text") {
                    return .decisionsV1MultiExtractTextAnswer(try OpenRouter.DecisionsV1MultiExtractTextAnswer.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("multi_extract_number") {
                    return .decisionsV1MultiExtractNumberAnswer(try OpenRouter.DecisionsV1MultiExtractNumberAnswer.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("multi_extract_date") {
                    return .decisionsV1MultiExtractDateAnswer(try OpenRouter.DecisionsV1MultiExtractDateAnswer.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .decisionsNoulAnswer(let value): try OpenRouter.DecisionsNoulAnswer.coder.json(value)
                case .decisionsChoiceAnswer(let value): try OpenRouter.DecisionsChoiceAnswer.coder.json(value)
                case .decisionsScoreAnswer(let value): try OpenRouter.DecisionsScoreAnswer.coder.json(value)
                case .decisionsBoxAnswer(let value): try OpenRouter.DecisionsBoxAnswer.coder.json(value)
                case .decisionsMultiChoiceAnswer(let value): try OpenRouter.DecisionsMultiChoiceAnswer.coder.json(value)
                case .decisionsRefusalAnswer(let value): try OpenRouter.DecisionsRefusalAnswer.coder.json(value)
                case .decisionsV1ExtractTextAnswer(let value): try OpenRouter.DecisionsV1ExtractTextAnswer.coder.json(value)
                case .decisionsV1ExtractNumberAnswer(let value): try OpenRouter.DecisionsV1ExtractNumberAnswer.coder.json(value)
                case .decisionsV1ExtractDateAnswer(let value): try OpenRouter.DecisionsV1ExtractDateAnswer.coder.json(value)
                case .decisionsV1ExtractTimeAnswer(let value): try OpenRouter.DecisionsV1ExtractTimeAnswer.coder.json(value)
                case .decisionsV1ExtractDatetimeAnswer(let value): try OpenRouter.DecisionsV1ExtractDatetimeAnswer.coder.json(value)
                case .decisionsV1ExtractDurationAnswer(let value): try OpenRouter.DecisionsV1ExtractDurationAnswer.coder.json(value)
                case .decisionsV1ExtractEstimateAnswer(let value): try OpenRouter.DecisionsV1ExtractEstimateAnswer.coder.json(value)
                case .decisionsV1ExtractForecastAnswer(let value): try OpenRouter.DecisionsV1ExtractForecastAnswer.coder.json(value)
                case .decisionsV1MultiExtractTextAnswer(let value): try OpenRouter.DecisionsV1MultiExtractTextAnswer.coder.json(value)
                case .decisionsV1MultiExtractNumberAnswer(let value): try OpenRouter.DecisionsV1MultiExtractNumberAnswer.coder.json(value)
                case .decisionsV1MultiExtractDateAnswer(let value): try OpenRouter.DecisionsV1MultiExtractDateAnswer.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsV1Response {
    public enum Answers: Hashable, Sendable, JSON.Coded {
        indirect case decisionsNoulAnswer(OpenRouter.DecisionsNoulAnswer)
        indirect case decisionsChoiceAnswer(OpenRouter.DecisionsChoiceAnswer)
        indirect case decisionsScoreAnswer(OpenRouter.DecisionsScoreAnswer)
        indirect case decisionsBoxAnswer(OpenRouter.DecisionsBoxAnswer)
        indirect case decisionsMultiChoiceAnswer(OpenRouter.DecisionsMultiChoiceAnswer)
        indirect case decisionsRefusalAnswer(OpenRouter.DecisionsRefusalAnswer)
        indirect case decisionsV1ExtractTextAnswer(OpenRouter.DecisionsV1ExtractTextAnswer)
        indirect case decisionsV1ExtractNumberAnswer(OpenRouter.DecisionsV1ExtractNumberAnswer)
        indirect case decisionsV1ExtractDateAnswer(OpenRouter.DecisionsV1ExtractDateAnswer)
        indirect case decisionsV1ExtractTimeAnswer(OpenRouter.DecisionsV1ExtractTimeAnswer)
        indirect case decisionsV1ExtractDatetimeAnswer(OpenRouter.DecisionsV1ExtractDatetimeAnswer)
        indirect case decisionsV1ExtractDurationAnswer(OpenRouter.DecisionsV1ExtractDurationAnswer)
        indirect case decisionsV1ExtractEstimateAnswer(OpenRouter.DecisionsV1ExtractEstimateAnswer)
        indirect case decisionsV1ExtractForecastAnswer(OpenRouter.DecisionsV1ExtractForecastAnswer)
        indirect case decisionsV1MultiExtractTextAnswer(OpenRouter.DecisionsV1MultiExtractTextAnswer)
        indirect case decisionsV1MultiExtractNumberAnswer(OpenRouter.DecisionsV1MultiExtractNumberAnswer)
        indirect case decisionsV1MultiExtractDateAnswer(OpenRouter.DecisionsV1MultiExtractDateAnswer)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsV1Response {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var cost: Double?
        public var costDetails: OpenRouter.CostDetails?
        public var imageTokens: Int64?
        public var inputTokensDetails: OpenRouter.DecisionsUsageInputTokensDetails?
        public var isByok: Bool?
        public var passes: Int64?
        public var schemaTokens: Int64?
        public var stateTokens: Int64?

        public init(
            inputTokens: Int64,
            outputTokens: Int64,
            cost: Double? = nil,
            costDetails: OpenRouter.CostDetails? = nil,
            imageTokens: Int64? = nil,
            inputTokensDetails: OpenRouter.DecisionsUsageInputTokensDetails? = nil,
            isByok: Bool? = nil,
            passes: Int64? = nil,
            schemaTokens: Int64? = nil,
            stateTokens: Int64? = nil
        ) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.cost = cost
            self.costDetails = costDetails
            self.imageTokens = imageTokens
            self.inputTokensDetails = inputTokensDetails
            self.isByok = isByok
            self.passes = passes
            self.schemaTokens = schemaTokens
            self.stateTokens = stateTokens
        }
    }
}
