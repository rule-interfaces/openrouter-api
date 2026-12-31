public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatWebSearchCitationAnnotation: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ChatWebSearchCitationAnnotation.TypeValue
        public var webSearchCitation: OpenRouter.ChatWebSearchCitationAnnotation.WebSearchCitation

        public init(webSearchCitation: OpenRouter.ChatWebSearchCitationAnnotation.WebSearchCitation) {
            self.webSearchCitation = webSearchCitation
            self.type = .webSearchCitation
        }

        private init(type: OpenRouter.ChatWebSearchCitationAnnotation.TypeValue, webSearchCitation: OpenRouter.ChatWebSearchCitationAnnotation.WebSearchCitation) {
            self.type = type
            self.webSearchCitation = webSearchCitation
        }
    }
}

extension OpenRouter.ChatWebSearchCitationAnnotation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatWebSearchCitationAnnotation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchCitation = "web_search_citation"
    }
}

extension OpenRouter.ChatWebSearchCitationAnnotation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebSearchCitation: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var citedText: String?
        public var encryptedIndex: String?
        public var title: String?

        public init(url: String, citedText: String? = nil, encryptedIndex: String? = nil, title: String? = nil) {
            self.url = url
            self.citedText = citedText
            self.encryptedIndex = encryptedIndex
            self.title = title
        }
    }
}
