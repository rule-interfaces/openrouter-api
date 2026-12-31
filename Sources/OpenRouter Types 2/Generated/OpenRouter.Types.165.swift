public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechReferenceCount: Hashable, Sendable, JSON.Coded {
        public var min: Int64
        public let type: OpenRouter.SpeechReferenceCount.TypeValue
        public var max: Int64?

        public init(min: Int64, max: Int64? = nil) {
            self.min = min
            self.max = max
            self.type = .integer
        }

        private init(min: Int64, type: OpenRouter.SpeechReferenceCount.TypeValue, max: Int64?) {
            self.min = min
            self.type = type
            self.max = max
        }
    }
}

extension OpenRouter.SpeechReferenceCount.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.SpeechReferenceCount {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case integer
    }
}
