public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningSummaryText: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: OpenRouter.ReasoningSummaryText.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .summaryText
        }

        private init(text: String, type: OpenRouter.ReasoningSummaryText.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension OpenRouter.ReasoningSummaryText.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ReasoningSummaryText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case summaryText = "summary_text"
    }
}
