public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCitationPageLocation: Hashable, Sendable, JSON.Coded {
        public var citedText: String
        public var documentIndex: Int64
        public var endPageNumber: Int64
        public var startPageNumber: Int64
        public let type: OpenRouter.AnthropicCitationPageLocation.TypeValue
        public var documentTitle: String?
        public var fileId: String?

        public init(citedText: String, documentIndex: Int64, endPageNumber: Int64, startPageNumber: Int64, documentTitle: String? = nil, fileId: String? = nil) {
            self.citedText = citedText
            self.documentIndex = documentIndex
            self.endPageNumber = endPageNumber
            self.startPageNumber = startPageNumber
            self.documentTitle = documentTitle
            self.fileId = fileId
            self.type = .pageLocation
        }

        private init(
            citedText: String,
            documentIndex: Int64,
            endPageNumber: Int64,
            startPageNumber: Int64,
            type: OpenRouter.AnthropicCitationPageLocation.TypeValue,
            documentTitle: String?,
            fileId: String?
        ) {
            self.citedText = citedText
            self.documentIndex = documentIndex
            self.endPageNumber = endPageNumber
            self.startPageNumber = startPageNumber
            self.type = type
            self.documentTitle = documentTitle
            self.fileId = fileId
        }
    }
}

extension OpenRouter.AnthropicCitationPageLocation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicCitationPageLocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pageLocation = "page_location"
    }
}
