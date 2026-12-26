public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionDurationField: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ExtractionDurationField.TypeValue
        public var decimals: Int64?
        public var instructions: String?
        public var integer: Bool?
        public var nullThreshold: Double?
        public var unit: String?

        public init(decimals: Int64? = nil, instructions: String? = nil, integer: Bool? = nil, nullThreshold: Double? = nil, unit: String? = nil) {
            self.decimals = decimals
            self.instructions = instructions
            self.integer = integer
            self.nullThreshold = nullThreshold
            self.unit = unit
            self.type = .duration
        }

        private init(type: OpenRouter.ExtractionDurationField.TypeValue, decimals: Int64?, instructions: String?, integer: Bool?, nullThreshold: Double?, unit: String?) {
            self.type = type
            self.decimals = decimals
            self.instructions = instructions
            self.integer = integer
            self.nullThreshold = nullThreshold
            self.unit = unit
        }
    }
}

extension OpenRouter.ExtractionDurationField.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ExtractionDurationField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duration
    }
}
