public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouterContracts1.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Query: Query.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenRouterContracts1.Analytics.Query.Request.Create) async throws(OpenRouter.Failure) -> OpenRouterContracts1.Analytics.Query.Reply.Create
        }
    }
}

extension OpenRouterContracts1.Analytics.Query: HTTP.Interface {}

extension OpenRouterContracts1.Analytics.Query.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/analytics/query"
        HTTP.Body.json(OpenRouterContracts1.Analytics.Query.Request.Create.self)
    }
}

extension OpenRouterContracts1.Analytics.Query {
    public enum Request {}
}

extension OpenRouterContracts1.Analytics.Query.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var metrics: [String]
        public var apiKeyTagKey: String?
        public var classifierDimensions: OpenRouterContracts1.Analytics.Query.Request.Create.ClassifierDimensions?
        public var classifierFilters: OpenRouterContracts1.Analytics.Query.Request.Create.ClassifierFilters?
        public var dimensions: [String]?
        public var filters: [OpenRouter.Filter]?
        public var granularity: String?
        public var groupLimit: Int64?
        public var limit: Int64?
        public var orderBy: OpenRouterContracts1.Analytics.Query.Request.Create.OrderBy?
        public var timeRange: OpenRouterContracts1.Analytics.Query.Request.Create.TimeRange?

        public init(
            metrics: [String],
            apiKeyTagKey: String? = nil,
            classifierDimensions: OpenRouterContracts1.Analytics.Query.Request.Create.ClassifierDimensions? = nil,
            classifierFilters: OpenRouterContracts1.Analytics.Query.Request.Create.ClassifierFilters? = nil,
            dimensions: [String]? = nil,
            filters: [OpenRouter.Filter]? = nil,
            granularity: String? = nil,
            groupLimit: Int64? = nil,
            limit: Int64? = nil,
            orderBy: OpenRouterContracts1.Analytics.Query.Request.Create.OrderBy? = nil,
            timeRange: OpenRouterContracts1.Analytics.Query.Request.Create.TimeRange? = nil
        ) {
            self.metrics = metrics
            self.apiKeyTagKey = apiKeyTagKey
            self.classifierDimensions = classifierDimensions
            self.classifierFilters = classifierFilters
            self.dimensions = dimensions
            self.filters = filters
            self.granularity = granularity
            self.groupLimit = groupLimit
            self.limit = limit
            self.orderBy = orderBy
            self.timeRange = timeRange
        }
    }
}

extension OpenRouterContracts1.Analytics.Query {
    public enum Reply {}
}

extension OpenRouterContracts1.Analytics.Query.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouterContracts1.Analytics.Query.Reply.Create.Data

        public init(data: OpenRouterContracts1.Analytics.Query.Reply.Create.Data) {
            self.data = data
        }
    }
}

extension OpenRouterContracts1.Analytics.Query.Request.Create.OrderBy.Direction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "asc": .asc
            case "desc": .desc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .asc: "asc"
        case .desc: "desc"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts1.Analytics.Query.Request.Create.OrderBy {
    public enum Direction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case asc
        case desc
        case other(String)
    }
}

extension OpenRouterContracts1.Analytics.Query.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClassifierDimensions: Hashable, Sendable, JSON.Coded {
        public var classifierId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var dimensionNames: [String]?
        public var includeNulls: Bool?

        public init(classifierId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, dimensionNames: [String]? = nil, includeNulls: Bool? = nil) {
            self.classifierId = classifierId
            self.dimensionNames = dimensionNames
            self.includeNulls = includeNulls
        }
    }
}

extension OpenRouterContracts1.Analytics.Query.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClassifierFilters: Hashable, Sendable, JSON.Coded {
        public var classifierId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var filters: [OpenRouter.ClassifierFiltersFilter]

        public init(classifierId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, filters: [OpenRouter.ClassifierFiltersFilter]) {
            self.classifierId = classifierId
            self.filters = filters
        }
    }
}

extension OpenRouterContracts1.Analytics.Query.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderBy: Hashable, Sendable, JSON.Coded {
        public var direction: OpenRouterContracts1.Analytics.Query.Request.Create.OrderBy.Direction
        public var field: String

        public init(direction: OpenRouterContracts1.Analytics.Query.Request.Create.OrderBy.Direction, field: String) {
            self.direction = direction
            self.field = field
        }
    }
}

extension OpenRouterContracts1.Analytics.Query.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeRange: Hashable, Sendable, JSON.Coded {
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.end = end
            self.start = start
        }
    }
}

extension OpenRouterContracts1.Analytics.Query.Reply.Create.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var queryTimeMs: Double
        public var rowCount: Int64
        public var truncated: Bool

        public init(queryTimeMs: Double, rowCount: Int64, truncated: Bool) {
            self.queryTimeMs = queryTimeMs
            self.rowCount = rowCount
            self.truncated = truncated
        }
    }
}

extension OpenRouterContracts1.Analytics.Query.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var data: [JSON]
        public var metadata: OpenRouterContracts1.Analytics.Query.Reply.Create.Data.Metadata
        @Named("cachedAt")
        public var cachedAt: Double?
        public var warnings: [String]?

        public init(data: [JSON], metadata: OpenRouterContracts1.Analytics.Query.Reply.Create.Data.Metadata, cachedAt: Double? = nil, warnings: [String]? = nil) {
            self.data = data
            self.metadata = metadata
            self.cachedAt = cachedAt
            self.warnings = warnings
        }
    }
}
