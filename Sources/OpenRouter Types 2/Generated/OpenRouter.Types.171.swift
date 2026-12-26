public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReasoningDetailSummary: Hashable, Sendable, JSON.Coded {
        public var summary: String
        public let type: OpenRouter.ReasoningDetailSummary.TypeValue
        public var format: String?
        public var id: String?
        public var index: Int64?

        public init(summary: String, format: String? = nil, id: String? = nil, index: Int64? = nil) {
            self.summary = summary
            self.format = format
            self.id = id
            self.index = index
            self.type = .reasoningSummary
        }

        private init(summary: String, type: OpenRouter.ReasoningDetailSummary.TypeValue, format: String?, id: String?, index: Int64?) {
            self.summary = summary
            self.type = type
            self.format = format
            self.id = id
            self.index = index
        }
    }
}

extension OpenRouter.ReasoningDetailSummary.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ReasoningDetailSummary {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoningSummary = "reasoning.summary"
    }
}
