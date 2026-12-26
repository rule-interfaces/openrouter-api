public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicDocumentBlock: Hashable, Sendable, JSON.Coded {
        public var source: OpenRouter.AnthropicDocumentBlock.Source
        public let type: OpenRouter.AnthropicDocumentBlock.TypeValue
        public var citations: OpenRouter.AnthropicCitationsConfig?
        public var title: String?

        public init(source: OpenRouter.AnthropicDocumentBlock.Source, citations: OpenRouter.AnthropicCitationsConfig? = nil, title: String? = nil) {
            self.source = source
            self.citations = citations
            self.title = title
            self.type = .document
        }

        private init(source: OpenRouter.AnthropicDocumentBlock.Source, type: OpenRouter.AnthropicDocumentBlock.TypeValue, citations: OpenRouter.AnthropicCitationsConfig?, title: String?) {
            self.source = source
            self.type = type
            self.citations = citations
            self.title = title
        }
    }
}

extension OpenRouter.AnthropicDocumentBlock.Source {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["media_type"] == .string("application/pdf") && json["type"] == .string("base64") {
                    return .anthropicBase64PdfSource(try OpenRouter.AnthropicBase64PdfSource.coder.parse(json: json))
                }
                if json.isObject && json["media_type"] == .string("text/plain") && json["type"] == .string("text") {
                    return .anthropicPlainTextSource(try OpenRouter.AnthropicPlainTextSource.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicBase64PdfSource(let value): try OpenRouter.AnthropicBase64PdfSource.coder.json(value)
                case .anthropicPlainTextSource(let value): try OpenRouter.AnthropicPlainTextSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.AnthropicDocumentBlock.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicDocumentBlock {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case anthropicBase64PdfSource(OpenRouter.AnthropicBase64PdfSource)
        indirect case anthropicPlainTextSource(OpenRouter.AnthropicPlainTextSource)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicDocumentBlock {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case document
    }
}
