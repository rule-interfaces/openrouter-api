public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsV1MultiExtractNumberQuestion: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.DecisionsV1MultiExtractNumberQuestion.TypeValue
        public var criteria: OpenRouter.DecisionsV1MultiExtractNumberQuestion.Criteria?
        public var instructions: String?

        public init(criteria: OpenRouter.DecisionsV1MultiExtractNumberQuestion.Criteria? = nil, instructions: String? = nil) {
            self.criteria = criteria
            self.instructions = instructions
            self.type = .multiExtractNumber
        }

        private init(type: OpenRouter.DecisionsV1MultiExtractNumberQuestion.TypeValue, criteria: OpenRouter.DecisionsV1MultiExtractNumberQuestion.Criteria?, instructions: String?) {
            self.type = type
            self.criteria = criteria
            self.instructions = instructions
        }
    }
}

extension OpenRouter.DecisionsV1MultiExtractNumberQuestion.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsV1MultiExtractNumberQuestion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Criteria: Hashable, Sendable, JSON.Coded {
        public var decimals: Int64?
        public var integer: Bool?
        public var nullThreshold: Double?
        public var unit: String?

        public init(decimals: Int64? = nil, integer: Bool? = nil, nullThreshold: Double? = nil, unit: String? = nil) {
            self.decimals = decimals
            self.integer = integer
            self.nullThreshold = nullThreshold
            self.unit = unit
        }
    }
}

extension OpenRouter.DecisionsV1MultiExtractNumberQuestion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case multiExtractNumber = "multi_extract_number"
    }
}
