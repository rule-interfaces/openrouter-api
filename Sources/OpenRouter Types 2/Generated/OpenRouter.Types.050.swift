public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PredictionContentText: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouter.PredictionContentText.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(text: String, type: OpenRouter.PredictionContentText.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension OpenRouter.PredictionContentText.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.PredictionContentText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
