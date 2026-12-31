public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicDocumentBlockParam: Hashable, Sendable, JSON.Coded {
        public var source: OpenRouter.AnthropicDocumentBlockParam.Source
        public let type: OpenRouter.AnthropicDocumentBlockParam.TypeValue
        public var cacheControl: OpenRouter.AnthropicCacheControlDirective?
        public var citations: OpenRouter.AnthropicDocumentBlockParam.Citations?
        public var context: String?
        public var title: String?

        public init(
            source: OpenRouter.AnthropicDocumentBlockParam.Source,
            cacheControl: OpenRouter.AnthropicCacheControlDirective? = nil,
            citations: OpenRouter.AnthropicDocumentBlockParam.Citations? = nil,
            context: String? = nil,
            title: String? = nil
        ) {
            self.source = source
            self.cacheControl = cacheControl
            self.citations = citations
            self.context = context
            self.title = title
            self.type = .document
        }

        private init(
            source: OpenRouter.AnthropicDocumentBlockParam.Source,
            type: OpenRouter.AnthropicDocumentBlockParam.TypeValue,
            cacheControl: OpenRouter.AnthropicCacheControlDirective?,
            citations: OpenRouter.AnthropicDocumentBlockParam.Citations?,
            context: String?,
            title: String?
        ) {
            self.source = source
            self.type = type
            self.cacheControl = cacheControl
            self.citations = citations
            self.context = context
            self.title = title
        }
    }
}

extension OpenRouter.AnthropicDocumentBlockParam.Source.Content.ContentValue.List {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .anthropicTextBlockParam(try OpenRouter.AnthropicTextBlockParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .anthropicImageBlockParam(try OpenRouter.AnthropicImageBlockParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicTextBlockParam(let value): try OpenRouter.AnthropicTextBlockParam.coder.json(value)
                case .anthropicImageBlockParam(let value): try OpenRouter.AnthropicImageBlockParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.AnthropicDocumentBlockParam.Source.Content.ContentValue {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.AnthropicDocumentBlockParam.Source.Content.ContentValue.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.AnthropicDocumentBlockParam.Source.Content.ContentValue.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.AnthropicDocumentBlockParam.Source.Content.ContentValue {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case anthropicTextBlockParam(OpenRouter.AnthropicTextBlockParam)
        indirect case anthropicImageBlockParam(OpenRouter.AnthropicImageBlockParam)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicDocumentBlockParam.Source.Content.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicDocumentBlockParam.Source.Content {
    public enum ContentValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenRouter.AnthropicDocumentBlockParam.Source.Content.ContentValue.List])
        case other(JSON)
    }
}

extension OpenRouter.AnthropicDocumentBlockParam.Source.Content {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case content
    }
}

extension OpenRouter.AnthropicDocumentBlockParam.Source {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["media_type"] == .string("application/pdf") && json["type"] == .string("base64") {
                    return .anthropicBase64PdfSource(try OpenRouter.AnthropicBase64PdfSource.coder.parse(json: json))
                }
                if json.isObject && json["media_type"] == .string("text/plain") && json["type"] == .string("text") {
                    return .anthropicPlainTextSource(try OpenRouter.AnthropicPlainTextSource.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("content") { return .content(try OpenRouter.AnthropicDocumentBlockParam.Source.Content.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("url") { return .anthropicUrlPdfSource(try OpenRouter.AnthropicUrlPdfSource.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("file") { return .anthropicFileDocumentSource(try OpenRouter.AnthropicFileDocumentSource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .anthropicBase64PdfSource(let value): try OpenRouter.AnthropicBase64PdfSource.coder.json(value)
                case .anthropicPlainTextSource(let value): try OpenRouter.AnthropicPlainTextSource.coder.json(value)
                case .content(let value): try OpenRouter.AnthropicDocumentBlockParam.Source.Content.coder.json(value)
                case .anthropicUrlPdfSource(let value): try OpenRouter.AnthropicUrlPdfSource.coder.json(value)
                case .anthropicFileDocumentSource(let value): try OpenRouter.AnthropicFileDocumentSource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.AnthropicDocumentBlockParam.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Content: Hashable, Sendable, JSON.Coded {
        public var content: OpenRouter.AnthropicDocumentBlockParam.Source.Content.ContentValue
        public let type: OpenRouter.AnthropicDocumentBlockParam.Source.Content.TypeValue

        public init(content: OpenRouter.AnthropicDocumentBlockParam.Source.Content.ContentValue) {
            self.content = content
            self.type = .content
        }

        private init(content: OpenRouter.AnthropicDocumentBlockParam.Source.Content.ContentValue, type: OpenRouter.AnthropicDocumentBlockParam.Source.Content.TypeValue) {
            self.content = content
            self.type = type
        }
    }
}

extension OpenRouter.AnthropicDocumentBlockParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.AnthropicDocumentBlockParam {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Citations: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension OpenRouter.AnthropicDocumentBlockParam {
    public enum Source: Hashable, Sendable, JSON.Coded {
        indirect case anthropicBase64PdfSource(OpenRouter.AnthropicBase64PdfSource)
        indirect case anthropicPlainTextSource(OpenRouter.AnthropicPlainTextSource)
        indirect case content(OpenRouter.AnthropicDocumentBlockParam.Source.Content)
        indirect case anthropicUrlPdfSource(OpenRouter.AnthropicUrlPdfSource)
        indirect case anthropicFileDocumentSource(OpenRouter.AnthropicFileDocumentSource)
        case other(JSON)
    }
}

extension OpenRouter.AnthropicDocumentBlockParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case document
    }
}
