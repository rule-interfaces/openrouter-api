public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtractionDatetimeField: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ExtractionDatetimeField.TypeValue
        public var instructions: String?
        public var nullThreshold: Double?
        public var unit: String?

        public init(instructions: String? = nil, nullThreshold: Double? = nil, unit: String? = nil) {
            self.instructions = instructions
            self.nullThreshold = nullThreshold
            self.unit = unit
            self.type = .datetime
        }

        private init(type: OpenRouter.ExtractionDatetimeField.TypeValue, instructions: String?, nullThreshold: Double?, unit: String?) {
            self.type = type
            self.instructions = instructions
            self.nullThreshold = nullThreshold
            self.unit = unit
        }
    }
}

extension OpenRouter.ExtractionDatetimeField.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ExtractionDatetimeField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datetime
    }
}
