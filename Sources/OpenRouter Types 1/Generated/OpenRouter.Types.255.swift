public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicCitationContentBlockLocation: Hashable, Sendable, JSON.Coded {
        public var citedText: String
        public var documentIndex: Int64
        public var endBlockIndex: Int64
        public var startBlockIndex: Int64
        public let type: OpenRouter.AnthropicCitationContentBlockLocation.TypeValue
        public var documentTitle: String?
        public var fileId: String?

        public init(citedText: String, documentIndex: Int64, endBlockIndex: Int64, startBlockIndex: Int64, documentTitle: String? = nil, fileId: String? = nil) {
            self.citedText = citedText
            self.documentIndex = documentIndex
            self.endBlockIndex = endBlockIndex
            self.startBlockIndex = startBlockIndex
            self.documentTitle = documentTitle
            self.fileId = fileId
            self.type = .contentBlockLocation
        }

        private init(
            citedText: String,
            documentIndex: Int64,
            endBlockIndex: Int64,
            startBlockIndex: Int64,
            type: OpenRouter.AnthropicCitationContentBlockLocation.TypeValue,
            documentTitle: String?,
            fileId: String?
        ) {
            self.citedText = citedText
            self.documentIndex = documentIndex
            self.endBlockIndex = endBlockIndex
            self.startBlockIndex = startBlockIndex
            self.type = type
            self.documentTitle = documentTitle
            self.fileId = fileId
        }
    }
}

extension OpenRouter.AnthropicCitationContentBlockLocation.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicCitationContentBlockLocation {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case contentBlockLocation = "content_block_location"
    }
}
