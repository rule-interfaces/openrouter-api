public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouterContracts2.Observability {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Destinations: Destinations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenRouterContracts2.Observability.Destinations.Request.ListQuery) async throws(OpenRouter.Failure) -> OpenRouter.ListObservabilityDestinationsResponse
            func create(_ request: OpenRouterContracts2.Observability.Destinations.Request.Create) async throws(OpenRouter.Failure) -> OpenRouter.CreateObservabilityDestinationResponse
            func get(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.GetObservabilityDestinationResponse
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: OpenRouterContracts2.Observability.Destinations.Request.Update
            ) async throws(OpenRouter.Failure) -> OpenRouter.UpdateObservabilityDestinationResponse
            func delete(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(OpenRouter.Failure) -> OpenRouter.DeleteObservabilityDestinationResponse
        }
    }
}

extension OpenRouterContracts2.Observability.Destinations: HTTP.Interface {}

extension OpenRouterContracts2.Observability.Destinations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/observability/destinations"
        HTTP.Query.form(OpenRouterContracts2.Observability.Destinations.Request.ListQuery.self)
    }
}

extension OpenRouterContracts2.Observability.Destinations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/observability/destinations"
        HTTP.Body.json(OpenRouterContracts2.Observability.Destinations.Request.Create.self)
    }
}

extension OpenRouterContracts2.Observability.Destinations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/observability/destinations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension OpenRouterContracts2.Observability.Destinations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/observability/destinations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(OpenRouterContracts2.Observability.Destinations.Request.Update.self)
    }
}

extension OpenRouterContracts2.Observability.Destinations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/observability/destinations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension OpenRouterContracts2.Observability.Destinations {
    public enum Request {}
}

extension OpenRouterContracts2.Observability.Destinations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(offset: Int64? = nil, limit: Int64? = nil, workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.offset = offset
            self.limit = limit
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Observability.Destinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: JSON
        public var name: String
        public var type: OpenRouterContracts2.Observability.Destinations.Request.Create.TypeValue
        public var apiKeyHashes: [String]?
        public var broadcastGenerationCost: Bool?
        public var broadcastGenerationCostAllocation: Bool?
        public var broadcastGenerationIdentity: Bool?
        public var broadcastGenerationRequestContext: Bool?
        public var enabled: Bool?
        public var filterRules: OpenRouter.ObservabilityFilterRulesConfigNullable?
        public var privacyMode: Bool?
        public var regions: [OpenRouterContracts2.Observability.Destinations.Request.Create.Regions]?
        public var samplingRate: Double?
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            config: JSON,
            name: String,
            type: OpenRouterContracts2.Observability.Destinations.Request.Create.TypeValue,
            apiKeyHashes: [String]? = nil,
            broadcastGenerationCost: Bool? = nil,
            broadcastGenerationCostAllocation: Bool? = nil,
            broadcastGenerationIdentity: Bool? = nil,
            broadcastGenerationRequestContext: Bool? = nil,
            enabled: Bool? = nil,
            filterRules: OpenRouter.ObservabilityFilterRulesConfigNullable? = nil,
            privacyMode: Bool? = nil,
            regions: [OpenRouterContracts2.Observability.Destinations.Request.Create.Regions]? = nil,
            samplingRate: Double? = nil,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.config = config
            self.name = name
            self.type = type
            self.apiKeyHashes = apiKeyHashes
            self.broadcastGenerationCost = broadcastGenerationCost
            self.broadcastGenerationCostAllocation = broadcastGenerationCostAllocation
            self.broadcastGenerationIdentity = broadcastGenerationIdentity
            self.broadcastGenerationRequestContext = broadcastGenerationRequestContext
            self.enabled = enabled
            self.filterRules = filterRules
            self.privacyMode = privacyMode
            self.regions = regions
            self.samplingRate = samplingRate
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouterContracts2.Observability.Destinations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var apiKeyHashes: [String]?
        public var broadcastGenerationCost: Bool?
        public var broadcastGenerationCostAllocation: Bool?
        public var broadcastGenerationIdentity: Bool?
        public var broadcastGenerationRequestContext: Bool?
        public var config: JSON?
        public var enabled: Bool?
        public var filterRules: OpenRouterContracts2.Observability.Destinations.Request.Update.FilterRules?
        public var name: String?
        public var privacyMode: Bool?
        public var regions: [OpenRouterContracts2.Observability.Destinations.Request.Update.Regions]?
        public var samplingRate: Double?

        public init(
            apiKeyHashes: [String]? = nil,
            broadcastGenerationCost: Bool? = nil,
            broadcastGenerationCostAllocation: Bool? = nil,
            broadcastGenerationIdentity: Bool? = nil,
            broadcastGenerationRequestContext: Bool? = nil,
            config: JSON? = nil,
            enabled: Bool? = nil,
            filterRules: OpenRouterContracts2.Observability.Destinations.Request.Update.FilterRules? = nil,
            name: String? = nil,
            privacyMode: Bool? = nil,
            regions: [OpenRouterContracts2.Observability.Destinations.Request.Update.Regions]? = nil,
            samplingRate: Double? = nil
        ) {
            self.apiKeyHashes = apiKeyHashes
            self.broadcastGenerationCost = broadcastGenerationCost
            self.broadcastGenerationCostAllocation = broadcastGenerationCostAllocation
            self.broadcastGenerationIdentity = broadcastGenerationIdentity
            self.broadcastGenerationRequestContext = broadcastGenerationRequestContext
            self.config = config
            self.enabled = enabled
            self.filterRules = filterRules
            self.name = name
            self.privacyMode = privacyMode
            self.regions = regions
            self.samplingRate = samplingRate
        }
    }
}

extension OpenRouterContracts2.Observability.Destinations.Request.Create.Regions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "europe": .europe
            case "us": .us
            case "eu": .eu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .europe: "europe"
        case .us: "us"
        case .eu: "eu"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Observability.Destinations.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "arize": .arize
            case "braintrust": .braintrust
            case "clickhouse": .clickhouse
            case "datadog": .datadog
            case "grafana": .grafana
            case "langfuse": .langfuse
            case "langsmith": .langsmith
            case "newrelic": .newrelic
            case "opik": .opik
            case "otel-collector": .otelCollector
            case "posthog": .posthog
            case "ramp": .ramp
            case "s3": .s3
            case "sentry": .sentry
            case "snowflake": .snowflake
            case "weave": .weave
            case "webhook": .webhook
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .arize: "arize"
        case .braintrust: "braintrust"
        case .clickhouse: "clickhouse"
        case .datadog: "datadog"
        case .grafana: "grafana"
        case .langfuse: "langfuse"
        case .langsmith: "langsmith"
        case .newrelic: "newrelic"
        case .opik: "opik"
        case .otelCollector: "otel-collector"
        case .posthog: "posthog"
        case .ramp: "ramp"
        case .s3: "s3"
        case .sentry: "sentry"
        case .snowflake: "snowflake"
        case .weave: "weave"
        case .webhook: "webhook"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Observability.Destinations.Request.Create {
    public enum Regions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case eu
        case other(String)
    }
}

extension OpenRouterContracts2.Observability.Destinations.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case arize
        case braintrust
        case clickhouse
        case datadog
        case grafana
        case langfuse
        case langsmith
        case newrelic
        case opik
        case otelCollector
        case posthog
        case ramp
        case s3
        case sentry
        case snowflake
        case weave
        case webhook
        case other(String)
    }
}

extension OpenRouterContracts2.Observability.Destinations.Request.Update.Regions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "europe": .europe
            case "us": .us
            case "eu": .eu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .europe: "europe"
        case .us: "us"
        case .eu: "eu"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts2.Observability.Destinations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterRules: Hashable, Sendable, JSON.Coded {
        public var groups: [OpenRouter.ObservabilityFilterRuleGroup]
        public var enabled: Bool?

        public init(groups: [OpenRouter.ObservabilityFilterRuleGroup], enabled: Bool? = nil) {
            self.groups = groups
            self.enabled = enabled
        }
    }
}

extension OpenRouterContracts2.Observability.Destinations.Request.Update {
    public enum Regions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case eu
        case other(String)
    }
}
