public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import OpenRouter_Types
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouterContracts3.Routing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProviderConfigs: ProviderConfigs.Interface, Sendable {
        public protocol Interface {
            func list() async throws(OpenRouter.Failure) -> OpenRouter.ListProviderRoutingConfigsResponse
            func get(workspaceId: String) async throws(OpenRouter.Failure) -> OpenRouter.ProviderRoutingConfigResponse
            func update(workspaceId: String, _ request: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update) async throws(OpenRouter.Failure) -> OpenRouter.ProviderRoutingConfigResponse
            func delete(
                workspaceId: String,
                _ query: OpenRouterContracts3.Routing.ProviderConfigs.Request.DeleteQuery
            ) async throws(OpenRouter.Failure) -> OpenRouter.DeleteProviderRoutingConfigResponse
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs: HTTP.Interface {}

extension OpenRouterContracts3.Routing.ProviderConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/routing/provider-configs"
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/routing/provider-configs"
        \.workspaceId
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/routing/provider-configs"
        \.workspaceId
        HTTP.Body.json(OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.self)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/routing/provider-configs"
        \.workspaceId
        HTTP.Query.form(OpenRouterContracts3.Routing.ProviderConfigs.Request.DeleteQuery.self)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs {
    public enum Request {}
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var `default`: [OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default]?
        public var models: [String: [OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models]]?
        public var requestOverrides: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            default: [OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default]? = nil,
            models: [String: [OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models]]? = nil,
            requestOverrides: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.`default` = `default`
            self.models = models
            self.requestOverrides = requestOverrides
            self.updatedAt = updatedAt
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.updatedAt = updatedAt
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Provider.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "byok": .byok
            case "onprem": .onprem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .byok: "byok"
        case .onprem: "onprem"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Provider {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Split.SplitValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "byok": .byok
            case "onprem": .onprem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .byok: "byok"
        case .onprem: "onprem"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Split.SplitValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitValue: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var share: Int64
        public var type: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Split.SplitValue.TypeValue

        public init(provider: String, share: Int64, type: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Split.SplitValue.TypeValue) {
            self.provider = provider
            self.share = share
            self.type = type
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["provider", "type"]) {
                    return .provider(try OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Provider.coder.parse(json: json))
                }
                if json.isObject && OpenRouter.has(json, ["split"]) { return .split(try OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Split.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .provider(let value): try OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Provider.coder.json(value)
                case .split(let value): try OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Split.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var type: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Provider.TypeValue

        public init(provider: String, type: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Provider.TypeValue) {
            self.provider = provider
            self.type = type
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var split: [OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Split.SplitValue]

        public init(split: [OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Split.SplitValue]) {
            self.split = split
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Provider.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "byok": .byok
            case "onprem": .onprem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .byok: "byok"
        case .onprem: "onprem"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Provider {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Split.SplitValue.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "byok": .byok
            case "onprem": .onprem
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .byok: "byok"
        case .onprem: "onprem"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Split.SplitValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitValue: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var share: Int64
        public var type: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Split.SplitValue.TypeValue

        public init(provider: String, share: Int64, type: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Split.SplitValue.TypeValue) {
            self.provider = provider
            self.share = share
            self.type = type
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["provider", "type"]) {
                    return .provider(try OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Provider.coder.parse(json: json))
                }
                if json.isObject && OpenRouter.has(json, ["split"]) { return .split(try OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Split.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .provider(let value): try OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Provider.coder.json(value)
                case .split(let value): try OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Split.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var type: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Provider.TypeValue

        public init(provider: String, type: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Provider.TypeValue) {
            self.provider = provider
            self.type = type
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var split: [OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Split.SplitValue]

        public init(split: [OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Split.SplitValue]) {
            self.split = split
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.DefaultAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ignore": .ignore
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ignore: "ignore"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderAllowFallbacks {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "ignore": .ignore
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .ignore: "ignore"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderIgnore {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "ignore": .ignore
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .ignore: "ignore"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderOnly {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "ignore": .ignore
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .ignore: "ignore"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderOrder {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "ignore": .ignore
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .ignore: "ignore"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderSort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "ignore": .ignore
            case "reject": .reject
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .ignore: "ignore"
        case .reject: "reject"
        case .other(let value): value
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields {
    public enum ProviderAllowFallbacks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields {
    public enum ProviderIgnore: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields {
    public enum ProviderOnly: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields {
    public enum ProviderOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields {
    public enum ProviderSort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides {
    public enum DefaultAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        @Named("provider.allow_fallbacks")
        public var providerAllowFallbacks: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderAllowFallbacks?
        @Named("provider.ignore")
        public var providerIgnore: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderIgnore?
        @Named("provider.only")
        public var providerOnly: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderOnly?
        @Named("provider.order")
        public var providerOrder: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderOrder?
        @Named("provider.sort")
        public var providerSort: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderSort?

        public init(
            providerAllowFallbacks: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderAllowFallbacks? = nil,
            providerIgnore: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderIgnore? = nil,
            providerOnly: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderOnly? = nil,
            providerOrder: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderOrder? = nil,
            providerSort: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields.ProviderSort? = nil
        ) {
            self.providerAllowFallbacks = providerAllowFallbacks
            self.providerIgnore = providerIgnore
            self.providerOnly = providerOnly
            self.providerOrder = providerOrder
            self.providerSort = providerSort
        }
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update {
    public enum Default: Hashable, Sendable, JSON.Coded {
        indirect case provider(OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Provider)
        indirect case split(OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Default.Split)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update {
    public enum Models: Hashable, Sendable, JSON.Coded {
        indirect case provider(OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Provider)
        indirect case split(OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.Models.Split)
        case other(JSON)
    }
}

extension OpenRouterContracts3.Routing.ProviderConfigs.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestOverrides: Hashable, Sendable, JSON.Coded {
        public var defaultAction: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.DefaultAction
        public var fields: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields

        public init(
            defaultAction: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.DefaultAction,
            fields: OpenRouterContracts3.Routing.ProviderConfigs.Request.Update.RequestOverrides.Fields
        ) {
            self.defaultAction = defaultAction
            self.fields = fields
        }
    }
}
