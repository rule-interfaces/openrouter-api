public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatUrlCitationAnnotation: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.ChatUrlCitationAnnotation.TypeValue
        public var urlCitation: OpenRouter.ChatUrlCitationAnnotation.UrlCitation

        public init(urlCitation: OpenRouter.ChatUrlCitationAnnotation.UrlCitation) {
            self.urlCitation = urlCitation
            self.type = .urlCitation
        }

        private init(type: OpenRouter.ChatUrlCitationAnnotation.TypeValue, urlCitation: OpenRouter.ChatUrlCitationAnnotation.UrlCitation) {
            self.type = type
            self.urlCitation = urlCitation
        }
    }
}

extension OpenRouter.ChatUrlCitationAnnotation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ChatUrlCitationAnnotation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urlCitation = "url_citation"
    }
}

extension OpenRouter.ChatUrlCitationAnnotation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrlCitation: Hashable, Sendable, JSON.Coded {
        public var endIndex: Int64
        public var startIndex: Int64
        public var title: String
        public var url: String
        public var content: String?
        public var uncited: Bool?

        public init(endIndex: Int64, startIndex: Int64, title: String, url: String, content: String? = nil, uncited: Bool? = nil) {
            self.endIndex = endIndex
            self.startIndex = startIndex
            self.title = title
            self.url = url
            self.content = content
            self.uncited = uncited
        }
    }
}
