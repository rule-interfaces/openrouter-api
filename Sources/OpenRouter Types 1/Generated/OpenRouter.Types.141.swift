public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCitationCharLocationParam: Hashable, Sendable, JSON.Coded {
        public var citedText: String
        public var documentIndex: Int64
        public var endCharIndex: Int64
        public var startCharIndex: Int64
        public let type: OpenRouter.AnthropicCitationCharLocationParam.TypeValue
        public var documentTitle: String?

        public init(citedText: String, documentIndex: Int64, endCharIndex: Int64, startCharIndex: Int64, documentTitle: String? = nil) {
            self.citedText = citedText
            self.documentIndex = documentIndex
            self.endCharIndex = endCharIndex
            self.startCharIndex = startCharIndex
            self.documentTitle = documentTitle
            self.type = .charLocation
        }

        private init(citedText: String, documentIndex: Int64, endCharIndex: Int64, startCharIndex: Int64, type: OpenRouter.AnthropicCitationCharLocationParam.TypeValue, documentTitle: String?) {
            self.citedText = citedText
            self.documentIndex = documentIndex
            self.endCharIndex = endCharIndex
            self.startCharIndex = startCharIndex
            self.type = type
            self.documentTitle = documentTitle
        }
    }
}

extension OpenRouter.AnthropicCitationCharLocationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicCitationCharLocationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case charLocation = "char_location"
    }
}
