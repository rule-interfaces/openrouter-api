public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicBase64PdfSource: Hashable, Sendable, JSON.Coded {
        public var data: String
        public let mediaType: OpenRouter.AnthropicBase64PdfSource.MediaType
        public let type: OpenRouter.AnthropicBase64PdfSource.TypeValue

        public init(data: String) {
            self.data = data
            self.mediaType = .applicationPdf
            self.type = .base64
        }

        private init(data: String, mediaType: OpenRouter.AnthropicBase64PdfSource.MediaType, type: OpenRouter.AnthropicBase64PdfSource.TypeValue) {
            self.data = data
            self.mediaType = mediaType
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicBase64PdfSource.MediaType {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicBase64PdfSource.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicBase64PdfSource {
    public enum MediaType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationPdf = "application/pdf"
    }
}

extension OpenRouter.AnthropicBase64PdfSource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case base64
    }
}
