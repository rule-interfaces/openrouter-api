public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsBoxAnswer: Hashable, Sendable, JSON.Coded {
        public var box: OpenRouter.DecisionsBoxAnswer.Box
        public let type: OpenRouter.DecisionsBoxAnswer.TypeValue
        public var confidence: Double?

        public init(box: OpenRouter.DecisionsBoxAnswer.Box, confidence: Double? = nil) {
            self.box = box
            self.confidence = confidence
            self.type = .box
        }

        private init(box: OpenRouter.DecisionsBoxAnswer.Box, type: OpenRouter.DecisionsBoxAnswer.TypeValue, confidence: Double?) {
            self.box = box
            self.type = type
            self.confidence = confidence
        }
    }
}

extension OpenRouter.DecisionsBoxAnswer.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsBoxAnswer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Box: Hashable, Sendable, JSON.Coded {
        public var bottom: Double
        public var left: Double
        public var right: Double
        public var top: Double

        public init(bottom: Double, left: Double, right: Double, top: Double) {
            self.bottom = bottom
            self.left = left
            self.right = right
            self.top = top
        }
    }
}

extension OpenRouter.DecisionsBoxAnswer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case box
    }
}
