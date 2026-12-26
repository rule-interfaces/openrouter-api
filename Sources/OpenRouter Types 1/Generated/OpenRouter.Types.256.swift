public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCitationWebSearchResultLocation: Hashable, Sendable, JSON.Coded {
        public var citedText: String
        public var encryptedIndex: String
        public let type: OpenRouter.AnthropicCitationWebSearchResultLocation.TypeValue
        public var url: String
        public var title: String?

        public init(citedText: String, encryptedIndex: String, url: String, title: String? = nil) {
            self.citedText = citedText
            self.encryptedIndex = encryptedIndex
            self.url = url
            self.title = title
            self.type = .webSearchResultLocation
        }

        private init(citedText: String, encryptedIndex: String, type: OpenRouter.AnthropicCitationWebSearchResultLocation.TypeValue, url: String, title: String?) {
            self.citedText = citedText
            self.encryptedIndex = encryptedIndex
            self.type = type
            self.url = url
            self.title = title
        }
    }
}

extension OpenRouter.AnthropicCitationWebSearchResultLocation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicCitationWebSearchResultLocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchResultLocation = "web_search_result_location"
    }
}
