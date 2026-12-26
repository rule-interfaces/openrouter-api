public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_4

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateObservabilityDestinationResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.UpdateObservabilityDestinationResponse.Data

        public init(data: OpenRouter.UpdateObservabilityDestinationResponse.Data) {
            self.data = data
        }
    }
}

extension OpenRouter.UpdateObservabilityDestinationResponse.Data {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("arize") { return .observabilityArizeDestination(try OpenRouter.ObservabilityArizeDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("braintrust") { return .observabilityBraintrustDestination(try OpenRouter.ObservabilityBraintrustDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clickhouse") { return .observabilityClickhouseDestination(try OpenRouter.ObservabilityClickhouseDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("datadog") { return .observabilityDatadogDestination(try OpenRouter.ObservabilityDatadogDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("grafana") { return .observabilityGrafanaDestination(try OpenRouter.ObservabilityGrafanaDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("langfuse") { return .observabilityLangfuseDestination(try OpenRouter.ObservabilityLangfuseDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("langsmith") { return .observabilityLangsmithDestination(try OpenRouter.ObservabilityLangsmithDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("newrelic") { return .observabilityNewrelicDestination(try OpenRouter.ObservabilityNewrelicDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("opik") { return .observabilityOpikDestination(try OpenRouter.ObservabilityOpikDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("otel-collector") {
                    return .observabilityOtelCollectorDestination(try OpenRouter.ObservabilityOtelCollectorDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("posthog") { return .observabilityPosthogDestination(try OpenRouter.ObservabilityPosthogDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("ramp") { return .observabilityRampDestination(try OpenRouter.ObservabilityRampDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("s3") { return .observabilityS3Destination(try OpenRouter.ObservabilityS3Destination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sentry") { return .observabilitySentryDestination(try OpenRouter.ObservabilitySentryDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("snowflake") { return .observabilitySnowflakeDestination(try OpenRouter.ObservabilitySnowflakeDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("weave") { return .observabilityWeaveDestination(try OpenRouter.ObservabilityWeaveDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("webhook") { return .observabilityWebhookDestination(try OpenRouter.ObservabilityWebhookDestination.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityArizeDestination(let value): try OpenRouter.ObservabilityArizeDestination.coder.json(value)
                case .observabilityBraintrustDestination(let value): try OpenRouter.ObservabilityBraintrustDestination.coder.json(value)
                case .observabilityClickhouseDestination(let value): try OpenRouter.ObservabilityClickhouseDestination.coder.json(value)
                case .observabilityDatadogDestination(let value): try OpenRouter.ObservabilityDatadogDestination.coder.json(value)
                case .observabilityGrafanaDestination(let value): try OpenRouter.ObservabilityGrafanaDestination.coder.json(value)
                case .observabilityLangfuseDestination(let value): try OpenRouter.ObservabilityLangfuseDestination.coder.json(value)
                case .observabilityLangsmithDestination(let value): try OpenRouter.ObservabilityLangsmithDestination.coder.json(value)
                case .observabilityNewrelicDestination(let value): try OpenRouter.ObservabilityNewrelicDestination.coder.json(value)
                case .observabilityOpikDestination(let value): try OpenRouter.ObservabilityOpikDestination.coder.json(value)
                case .observabilityOtelCollectorDestination(let value): try OpenRouter.ObservabilityOtelCollectorDestination.coder.json(value)
                case .observabilityPosthogDestination(let value): try OpenRouter.ObservabilityPosthogDestination.coder.json(value)
                case .observabilityRampDestination(let value): try OpenRouter.ObservabilityRampDestination.coder.json(value)
                case .observabilityS3Destination(let value): try OpenRouter.ObservabilityS3Destination.coder.json(value)
                case .observabilitySentryDestination(let value): try OpenRouter.ObservabilitySentryDestination.coder.json(value)
                case .observabilitySnowflakeDestination(let value): try OpenRouter.ObservabilitySnowflakeDestination.coder.json(value)
                case .observabilityWeaveDestination(let value): try OpenRouter.ObservabilityWeaveDestination.coder.json(value)
                case .observabilityWebhookDestination(let value): try OpenRouter.ObservabilityWebhookDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.UpdateObservabilityDestinationResponse {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case observabilityArizeDestination(OpenRouter.ObservabilityArizeDestination)
        indirect case observabilityBraintrustDestination(OpenRouter.ObservabilityBraintrustDestination)
        indirect case observabilityClickhouseDestination(OpenRouter.ObservabilityClickhouseDestination)
        indirect case observabilityDatadogDestination(OpenRouter.ObservabilityDatadogDestination)
        indirect case observabilityGrafanaDestination(OpenRouter.ObservabilityGrafanaDestination)
        indirect case observabilityLangfuseDestination(OpenRouter.ObservabilityLangfuseDestination)
        indirect case observabilityLangsmithDestination(OpenRouter.ObservabilityLangsmithDestination)
        indirect case observabilityNewrelicDestination(OpenRouter.ObservabilityNewrelicDestination)
        indirect case observabilityOpikDestination(OpenRouter.ObservabilityOpikDestination)
        indirect case observabilityOtelCollectorDestination(OpenRouter.ObservabilityOtelCollectorDestination)
        indirect case observabilityPosthogDestination(OpenRouter.ObservabilityPosthogDestination)
        indirect case observabilityRampDestination(OpenRouter.ObservabilityRampDestination)
        indirect case observabilityS3Destination(OpenRouter.ObservabilityS3Destination)
        indirect case observabilitySentryDestination(OpenRouter.ObservabilitySentryDestination)
        indirect case observabilitySnowflakeDestination(OpenRouter.ObservabilitySnowflakeDestination)
        indirect case observabilityWeaveDestination(OpenRouter.ObservabilityWeaveDestination)
        indirect case observabilityWebhookDestination(OpenRouter.ObservabilityWebhookDestination)
        case other(JSON)
    }
}
