public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsUrlCitationAnnotation: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.DecisionsUrlCitationAnnotation.TypeValue
        public var urlCitation: OpenRouter.DecisionsUrlCitationAnnotation.UrlCitation

        public init(urlCitation: OpenRouter.DecisionsUrlCitationAnnotation.UrlCitation) {
            self.urlCitation = urlCitation
            self.type = .urlCitation
        }

        private init(type: OpenRouter.DecisionsUrlCitationAnnotation.TypeValue, urlCitation: OpenRouter.DecisionsUrlCitationAnnotation.UrlCitation) {
            self.type = type
            self.urlCitation = urlCitation
        }
    }
}

extension OpenRouter.DecisionsUrlCitationAnnotation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.DecisionsUrlCitationAnnotation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urlCitation = "url_citation"
    }
}

extension OpenRouter.DecisionsUrlCitationAnnotation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlCitation: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var content: String?
        public var title: String?

        public init(url: String, content: String? = nil, title: String? = nil) {
            self.url = url
            self.content = content
            self.title = title
        }
    }
}
