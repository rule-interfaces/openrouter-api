public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsV1MultiExtractTextQuestion: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.DecisionsV1MultiExtractTextQuestion.TypeValue
        public var criteria: OpenRouter.DecisionsV1MultiExtractTextQuestion.Criteria?
        public var instructions: String?

        public init(criteria: OpenRouter.DecisionsV1MultiExtractTextQuestion.Criteria? = nil, instructions: String? = nil) {
            self.criteria = criteria
            self.instructions = instructions
            self.type = .multiExtractText
        }

        private init(type: OpenRouter.DecisionsV1MultiExtractTextQuestion.TypeValue, criteria: OpenRouter.DecisionsV1MultiExtractTextQuestion.Criteria?, instructions: String?) {
            self.type = type
            self.criteria = criteria
            self.instructions = instructions
        }
    }
}

extension OpenRouter.DecisionsV1MultiExtractTextQuestion.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsV1MultiExtractTextQuestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Criteria: Hashable, Sendable, JSON.Coded {
        public var nullThreshold: Double?
        public var unit: String?

        public init(nullThreshold: Double? = nil, unit: String? = nil) {
            self.nullThreshold = nullThreshold
            self.unit = unit
        }
    }
}

extension OpenRouter.DecisionsV1MultiExtractTextQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiExtractText = "multi_extract_text"
    }
}
