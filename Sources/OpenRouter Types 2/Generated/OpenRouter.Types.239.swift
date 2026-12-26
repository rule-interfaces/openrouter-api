public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct URLCitation: Hashable, Sendable, JSON.Coded {
        public var endIndex: Int64
        public var startIndex: Int64
        public var title: String
        public let type: OpenRouter.URLCitation.TypeValue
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
            self.type = .urlCitation
        }

        private init(endIndex: Int64, startIndex: Int64, title: String, type: OpenRouter.URLCitation.TypeValue, url: String, content: String?, uncited: Bool?) {
            self.endIndex = endIndex
            self.startIndex = startIndex
            self.title = title
            self.type = type
            self.url = url
            self.content = content
            self.uncited = uncited
        }
    }
}

extension OpenRouter.URLCitation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.URLCitation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urlCitation = "url_citation"
    }
}
