public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileParserPlugin: Hashable, Sendable, JSON.Coded {
        public let id: OpenRouter.FileParserPlugin.Id
        public var enabled: Bool?
        public var pdf: OpenRouter.PDFParserOptions?

        public init(enabled: Bool? = nil, pdf: OpenRouter.PDFParserOptions? = nil) {
            self.enabled = enabled
            self.pdf = pdf
            self.id = .fileParser
        }

        private init(id: OpenRouter.FileParserPlugin.Id, enabled: Bool?, pdf: OpenRouter.PDFParserOptions?) {
            self.id = id
            self.enabled = enabled
            self.pdf = pdf
        }
    }
}

extension OpenRouter.FileParserPlugin.Id {
    public var description: String { rawValue }
}

extension OpenRouter.FileParserPlugin {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileParser = "file-parser"
    }
}
