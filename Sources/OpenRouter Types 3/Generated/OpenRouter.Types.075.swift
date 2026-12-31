public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PDFParserOptions: Hashable, Sendable, JSON.Coded {
        public var engine: OpenRouter.PDFParserEngine?

        public init(engine: OpenRouter.PDFParserEngine? = nil) {
            self.engine = engine
        }
    }
}
