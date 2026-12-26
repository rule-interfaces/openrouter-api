public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCitationSearchResultLocationParam: Hashable, Sendable, JSON.Coded {
        public var citedText: String
        public var endBlockIndex: Int64
        public var searchResultIndex: Int64
        public var source: String
        public var startBlockIndex: Int64
        public let type: OpenRouter.AnthropicCitationSearchResultLocationParam.TypeValue
        public var title: String?

        public init(citedText: String, endBlockIndex: Int64, searchResultIndex: Int64, source: String, startBlockIndex: Int64, title: String? = nil) {
            self.citedText = citedText
            self.endBlockIndex = endBlockIndex
            self.searchResultIndex = searchResultIndex
            self.source = source
            self.startBlockIndex = startBlockIndex
            self.title = title
            self.type = .searchResultLocation
        }

        private init(
            citedText: String,
            endBlockIndex: Int64,
            searchResultIndex: Int64,
            source: String,
            startBlockIndex: Int64,
            type: OpenRouter.AnthropicCitationSearchResultLocationParam.TypeValue,
            title: String?
        ) {
            self.citedText = citedText
            self.endBlockIndex = endBlockIndex
            self.searchResultIndex = searchResultIndex
            self.source = source
            self.startBlockIndex = startBlockIndex
            self.type = type
            self.title = title
        }
    }
}

extension OpenRouter.AnthropicCitationSearchResultLocationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicCitationSearchResultLocationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case searchResultLocation = "search_result_location"
    }
}
