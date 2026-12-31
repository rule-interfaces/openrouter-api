public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsResponse: Hashable, Sendable, JSON.Coded {
        public var answers: [String: OpenRouter.DecisionsResponse.Answers]
        public var model: String
        public var usage: OpenRouter.DecisionsResponse.Usage
        public var annotations: [OpenRouter.DecisionsUrlCitationAnnotation]?
        public var id: String?
        public var provider: String?

        public init(
            answers: [String: OpenRouter.DecisionsResponse.Answers],
            model: String,
            usage: OpenRouter.DecisionsResponse.Usage,
            annotations: [OpenRouter.DecisionsUrlCitationAnnotation]? = nil,
            id: String? = nil,
            provider: String? = nil
        ) {
            self.answers = answers
            self.model = model
            self.usage = usage
            self.annotations = annotations
            self.id = id
            self.provider = provider
        }
    }
}

extension OpenRouter.DecisionsResponse.Answers {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("noul") { return .decisionsNoulAnswer(try OpenRouter.DecisionsNoulAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("choice") { return .decisionsChoiceAnswer(try OpenRouter.DecisionsChoiceAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("score") { return .decisionsScoreAnswer(try OpenRouter.DecisionsScoreAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("box") { return .decisionsBoxAnswer(try OpenRouter.DecisionsBoxAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multi_choice") { return .decisionsMultiChoiceAnswer(try OpenRouter.DecisionsMultiChoiceAnswer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("refusal") { return .decisionsRefusalAnswer(try OpenRouter.DecisionsRefusalAnswer.coder.parse(json: json)) }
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
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsResponse {
    public enum Answers: Hashable, Sendable, JSON.Coded {
        indirect case decisionsNoulAnswer(OpenRouter.DecisionsNoulAnswer)
        indirect case decisionsChoiceAnswer(OpenRouter.DecisionsChoiceAnswer)
        indirect case decisionsScoreAnswer(OpenRouter.DecisionsScoreAnswer)
        indirect case decisionsBoxAnswer(OpenRouter.DecisionsBoxAnswer)
        indirect case decisionsMultiChoiceAnswer(OpenRouter.DecisionsMultiChoiceAnswer)
        indirect case decisionsRefusalAnswer(OpenRouter.DecisionsRefusalAnswer)
        case other(JSON)
    }
}

extension OpenRouter.DecisionsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Usage: Hashable, Sendable, JSON.Coded {
        public var inputTokens: Int64
        public var outputTokens: Int64
        public var cost: Double?
        public var costDetails: OpenRouter.CostDetails?
        public var inputTokensDetails: OpenRouter.DecisionsUsageInputTokensDetails?
        public var isByok: Bool?

        public init(
            inputTokens: Int64,
            outputTokens: Int64,
            cost: Double? = nil,
            costDetails: OpenRouter.CostDetails? = nil,
            inputTokensDetails: OpenRouter.DecisionsUsageInputTokensDetails? = nil,
            isByok: Bool? = nil
        ) {
            self.inputTokens = inputTokens
            self.outputTokens = outputTokens
            self.cost = cost
            self.costDetails = costDetails
            self.inputTokensDetails = inputTokensDetails
            self.isByok = isByok
        }
    }
}
