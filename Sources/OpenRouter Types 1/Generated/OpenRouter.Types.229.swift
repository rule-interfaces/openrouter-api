public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionsEvidenceSource: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64
        public var block: Int64?
        public var message: Int64?
        public var path: [OpenRouter.DecisionsEvidenceSource.Path]?

        public init(end: Int64, start: Int64, block: Int64? = nil, message: Int64? = nil, path: [OpenRouter.DecisionsEvidenceSource.Path]? = nil) {
            self.end = end
            self.start = start
            self.block = block
            self.message = message
            self.path = path
        }
    }
}

extension OpenRouter.DecisionsEvidenceSource.Path {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.DecisionsEvidenceSource {
    public enum Path: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        case other(JSON)
    }
}
