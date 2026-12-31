public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechRangeParameter: Hashable, Sendable, JSON.Coded {
        public var max: Double
        public var min: Double
        public let type: OpenRouter.SpeechRangeParameter.TypeValue

        public init(max: Double, min: Double) {
            self.max = max
            self.min = min
            self.type = .range
        }

        private init(max: Double, min: Double, type: OpenRouter.SpeechRangeParameter.TypeValue) {
            self.max = max
            self.min = min
            self.type = type
        }
    }
}

extension OpenRouter.SpeechRangeParameter.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechRangeParameter {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case range
    }
}
