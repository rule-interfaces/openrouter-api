public import JSON
public import OpenRouter_Types_1

extension OpenRouter {
    public enum PDFParserEngine: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenRouter.PDFParserEngine.Choice)
        indirect case pdfText(String)
        case other(JSON)
    }
}

extension OpenRouter.PDFParserEngine.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mistral-ocr": .mistralOcr
            case "native": .native
            case "cloudflare-ai": .cloudflareAi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mistralOcr: "mistral-ocr"
        case .native: "native"
        case .cloudflareAi: "cloudflare-ai"
        case .other(let value): value
        }
    }
}

extension OpenRouter.PDFParserEngine {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("mistral-ocr"), .string("native"), .string("cloudflare-ai")].contains(json) {
                    return .choice(try OpenRouter.PDFParserEngine.Choice.coder.parse(json: json))
                }
                if json.isString && [.string("pdf-text")].contains(json) { return .pdfText(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenRouter.PDFParserEngine.Choice.coder.json(value)
                case .pdfText(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.PDFParserEngine {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mistralOcr
        case native
        case cloudflareAi
        case other(String)
    }
}
