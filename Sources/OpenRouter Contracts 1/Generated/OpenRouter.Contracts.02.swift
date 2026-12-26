public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouterContracts1.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Meta: Meta.Interface, Sendable {
        public protocol Interface {
            func get() async throws(OpenRouter.Failure) -> OpenRouterContracts1.Analytics.Meta.Reply.Get
        }
    }
}

extension OpenRouterContracts1.Analytics.Meta: HTTP.Interface {}

extension OpenRouterContracts1.Analytics.Meta.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/analytics/meta"
    }
}

extension OpenRouterContracts1.Analytics.Meta {
    public enum Reply {}
}

extension OpenRouterContracts1.Analytics.Meta.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouterContracts1.Analytics.Meta.Reply.Get.Data

        public init(data: OpenRouterContracts1.Analytics.Meta.Reply.Get.Data) {
            self.data = data
        }
    }
}

extension OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Granularities.Name {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "minute": .minute
            case "hour": .hour
            case "day": .day
            case "week": .week
            case "month": .month
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .minute: "minute"
        case .hour: "hour"
        case .day: "day"
        case .week: "week"
        case .month: "month"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Granularities {
    public enum Name: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case minute
        case hour
        case day
        case week
        case month
        case other(String)
    }
}

extension OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Metrics.DisplayFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "currency": .currency
            case "percent": .percent
            case "latency": .latency
            case "throughput": .throughput
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .currency: "currency"
        case .percent: "percent"
        case .latency: "latency"
        case .throughput: "throughput"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Metrics {
    public enum DisplayFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case currency
        case percent
        case latency
        case throughput
        case other(String)
    }
}

extension OpenRouterContracts1.Analytics.Meta.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dimensions: Hashable, Sendable, JSON.Coded {
        public var displayLabel: String
        public var name: String

        public init(displayLabel: String, name: String) {
            self.displayLabel = displayLabel
            self.name = name
        }
    }
}

extension OpenRouterContracts1.Analytics.Meta.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Granularities: Hashable, Sendable, JSON.Coded {
        public var displayLabel: String
        public var name: OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Granularities.Name

        public init(displayLabel: String, name: OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Granularities.Name) {
            self.displayLabel = displayLabel
            self.name = name
        }
    }
}

extension OpenRouterContracts1.Analytics.Meta.Reply.Get.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var displayFormat: OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Metrics.DisplayFormat
        public var displayLabel: String
        public var isRate: Bool
        public var name: String

        public init(displayFormat: OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Metrics.DisplayFormat, displayLabel: String, isRate: Bool, name: String) {
            self.displayFormat = displayFormat
            self.displayLabel = displayLabel
            self.isRate = isRate
            self.name = name
        }
    }
}

extension OpenRouterContracts1.Analytics.Meta.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var dimensions: [OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Dimensions]
        public var granularities: [OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Granularities]
        public var metrics: [OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Metrics]
        public var operators: [OpenRouter.Operator]

        public init(
            dimensions: [OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Dimensions],
            granularities: [OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Granularities],
            metrics: [OpenRouterContracts1.Analytics.Meta.Reply.Get.Data.Metrics],
            operators: [OpenRouter.Operator]
        ) {
            self.dimensions = dimensions
            self.granularities = granularities
            self.metrics = metrics
            self.operators = operators
        }
    }
}
