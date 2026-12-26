public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileSearchServerTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenRouter.FileSearchServerTool.TypeValue
        public var vectorStoreIds: [String]
        public var filters: OpenRouter.FileSearchServerTool.Filters?
        public var maxNumResults: Int64?
        public var rankingOptions: OpenRouter.FileSearchServerTool.RankingOptions?

        public init(
            vectorStoreIds: [String],
            filters: OpenRouter.FileSearchServerTool.Filters? = nil,
            maxNumResults: Int64? = nil,
            rankingOptions: OpenRouter.FileSearchServerTool.RankingOptions? = nil
        ) {
            self.vectorStoreIds = vectorStoreIds
            self.filters = filters
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
            self.type = .fileSearch
        }

        private init(
            type: OpenRouter.FileSearchServerTool.TypeValue,
            vectorStoreIds: [String],
            filters: OpenRouter.FileSearchServerTool.Filters?,
            maxNumResults: Int64?,
            rankingOptions: OpenRouter.FileSearchServerTool.RankingOptions?
        ) {
            self.type = type
            self.vectorStoreIds = vectorStoreIds
            self.filters = filters
            self.maxNumResults = maxNumResults
            self.rankingOptions = rankingOptions
        }
    }
}

extension OpenRouter.FileSearchServerTool.Filters.Key.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ne": .ne
            case "gt": .gt
            case "gte": .gte
            case "lt": .lt
            case "lte": .lte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ne: "ne"
        case .gt: "gt"
        case .gte: "gte"
        case .lt: "lt"
        case .lte: "lte"
        case .other(let value): value
        }
    }
}

extension OpenRouter.FileSearchServerTool.Filters.Key.Value.List {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.FileSearchServerTool.Filters.Key.Value {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenRouter.FileSearchServerTool.Filters.Key.Value.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(OpenRouter.FileSearchServerTool.Filters.Key.Value.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.FileSearchServerTool.Filters.Key.Value {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension OpenRouter.FileSearchServerTool.Filters.Key {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ne
        case gt
        case gte
        case lt
        case lte
        case other(String)
    }
}

extension OpenRouter.FileSearchServerTool.Filters.Key {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([OpenRouter.FileSearchServerTool.Filters.Key.Value.List])
        case other(JSON)
    }
}

extension OpenRouter.FileSearchServerTool.Filters {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["key", "type", "value"]) { return .key(try OpenRouter.FileSearchServerTool.Filters.Key.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["type", "filters"]) { return .compoundFilter(try OpenRouter.CompoundFilter.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .key(let value): try OpenRouter.FileSearchServerTool.Filters.Key.coder.json(value)
                case .compoundFilter(let value): try OpenRouter.CompoundFilter.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.FileSearchServerTool.Filters {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Key: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: OpenRouter.FileSearchServerTool.Filters.Key.TypeValue
        public var value: OpenRouter.FileSearchServerTool.Filters.Key.Value

        public init(key: String, type: OpenRouter.FileSearchServerTool.Filters.Key.TypeValue, value: OpenRouter.FileSearchServerTool.Filters.Key.Value) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension OpenRouter.FileSearchServerTool.RankingOptions.Ranker {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default-2024-11-15": .default2024MinusOne1minusOne5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .default2024MinusOne1minusOne5: "default-2024-11-15"
        case .other(let value): value
        }
    }
}

extension OpenRouter.FileSearchServerTool.RankingOptions {
    public enum Ranker: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case default2024MinusOne1minusOne5
        case other(String)
    }
}

extension OpenRouter.FileSearchServerTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.FileSearchServerTool {
    public enum Filters: Hashable, Sendable, JSON.Coded {
        indirect case key(OpenRouter.FileSearchServerTool.Filters.Key)
        indirect case compoundFilter(OpenRouter.CompoundFilter)
        case other(JSON)
    }
}

extension OpenRouter.FileSearchServerTool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RankingOptions: Hashable, Sendable, JSON.Coded {
        public var ranker: OpenRouter.FileSearchServerTool.RankingOptions.Ranker?
        public var scoreThreshold: Double?

        public init(ranker: OpenRouter.FileSearchServerTool.RankingOptions.Ranker? = nil, scoreThreshold: Double? = nil) {
            self.ranker = ranker
            self.scoreThreshold = scoreThreshold
        }
    }
}

extension OpenRouter.FileSearchServerTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case fileSearch = "file_search"
    }
}
