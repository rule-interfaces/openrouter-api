public import Coder
import Coder_Macros
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProviderRoutingConfigSummary: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var models: [String: [OpenRouter.ProviderRoutingConfigSummary.Models]]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var `default`: [OpenRouter.ProviderRoutingConfigSummary.Default]?
        public var requestOverrides: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            models: [String: [OpenRouter.ProviderRoutingConfigSummary.Models]],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            default: [OpenRouter.ProviderRoutingConfigSummary.Default]? = nil,
            requestOverrides: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.models = models
            self.updatedAt = updatedAt
            self.workspaceId = workspaceId
            self.`default` = `default`
            self.requestOverrides = requestOverrides
        }
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.Default.Provider.TypeValue {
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

extension OpenRouter.ProviderRoutingConfigSummary.Default.Provider {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.Default.Split.SplitValue.TypeValue {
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

extension OpenRouter.ProviderRoutingConfigSummary.Default.Split.SplitValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.Default.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitValue: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var share: Int64
        public var type: OpenRouter.ProviderRoutingConfigSummary.Default.Split.SplitValue.TypeValue

        public init(provider: String, share: Int64, type: OpenRouter.ProviderRoutingConfigSummary.Default.Split.SplitValue.TypeValue) {
            self.provider = provider
            self.share = share
            self.type = type
        }
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.Default {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["provider", "type"]) { return .provider(try OpenRouter.ProviderRoutingConfigSummary.Default.Provider.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["split"]) { return .split(try OpenRouter.ProviderRoutingConfigSummary.Default.Split.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .provider(let value): try OpenRouter.ProviderRoutingConfigSummary.Default.Provider.coder.json(value)
                case .split(let value): try OpenRouter.ProviderRoutingConfigSummary.Default.Split.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.Default {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var type: OpenRouter.ProviderRoutingConfigSummary.Default.Provider.TypeValue

        public init(provider: String, type: OpenRouter.ProviderRoutingConfigSummary.Default.Provider.TypeValue) {
            self.provider = provider
            self.type = type
        }
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.Default {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var split: [OpenRouter.ProviderRoutingConfigSummary.Default.Split.SplitValue]

        public init(split: [OpenRouter.ProviderRoutingConfigSummary.Default.Split.SplitValue]) {
            self.split = split
        }
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.Models.Provider.TypeValue {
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

extension OpenRouter.ProviderRoutingConfigSummary.Models.Provider {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.Models.Split.SplitValue.TypeValue {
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

extension OpenRouter.ProviderRoutingConfigSummary.Models.Split.SplitValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.Models.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitValue: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var share: Int64
        public var type: OpenRouter.ProviderRoutingConfigSummary.Models.Split.SplitValue.TypeValue

        public init(provider: String, share: Int64, type: OpenRouter.ProviderRoutingConfigSummary.Models.Split.SplitValue.TypeValue) {
            self.provider = provider
            self.share = share
            self.type = type
        }
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.Models {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["provider", "type"]) { return .provider(try OpenRouter.ProviderRoutingConfigSummary.Models.Provider.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["split"]) { return .split(try OpenRouter.ProviderRoutingConfigSummary.Models.Split.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .provider(let value): try OpenRouter.ProviderRoutingConfigSummary.Models.Provider.coder.json(value)
                case .split(let value): try OpenRouter.ProviderRoutingConfigSummary.Models.Split.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.Models {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var type: OpenRouter.ProviderRoutingConfigSummary.Models.Provider.TypeValue

        public init(provider: String, type: OpenRouter.ProviderRoutingConfigSummary.Models.Provider.TypeValue) {
            self.provider = provider
            self.type = type
        }
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.Models {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var split: [OpenRouter.ProviderRoutingConfigSummary.Models.Split.SplitValue]

        public init(split: [OpenRouter.ProviderRoutingConfigSummary.Models.Split.SplitValue]) {
            self.split = split
        }
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.DefaultAction {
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

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderAllowFallbacks {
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

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderIgnore {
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

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderOnly {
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

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderOrder {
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

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderSort {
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

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields {
    public enum ProviderAllowFallbacks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields {
    public enum ProviderIgnore: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields {
    public enum ProviderOnly: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields {
    public enum ProviderOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields {
    public enum ProviderSort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides {
    public enum DefaultAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfigSummary.RequestOverrides {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        @Named("provider.allow_fallbacks")
        public var providerAllowFallbacks: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderAllowFallbacks?
        @Named("provider.ignore")
        public var providerIgnore: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderIgnore?
        @Named("provider.only")
        public var providerOnly: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderOnly?
        @Named("provider.order")
        public var providerOrder: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderOrder?
        @Named("provider.sort")
        public var providerSort: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderSort?

        public init(
            providerAllowFallbacks: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderAllowFallbacks? = nil,
            providerIgnore: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderIgnore? = nil,
            providerOnly: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderOnly? = nil,
            providerOrder: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderOrder? = nil,
            providerSort: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields.ProviderSort? = nil
        ) {
            self.providerAllowFallbacks = providerAllowFallbacks
            self.providerIgnore = providerIgnore
            self.providerOnly = providerOnly
            self.providerOrder = providerOrder
            self.providerSort = providerSort
        }
    }
}

extension OpenRouter.ProviderRoutingConfigSummary {
    public enum Default: Hashable, Sendable, JSON.Coded {
        indirect case provider(OpenRouter.ProviderRoutingConfigSummary.Default.Provider)
        indirect case split(OpenRouter.ProviderRoutingConfigSummary.Default.Split)
        case other(JSON)
    }
}

extension OpenRouter.ProviderRoutingConfigSummary {
    public enum Models: Hashable, Sendable, JSON.Coded {
        indirect case provider(OpenRouter.ProviderRoutingConfigSummary.Models.Provider)
        indirect case split(OpenRouter.ProviderRoutingConfigSummary.Models.Split)
        case other(JSON)
    }
}

extension OpenRouter.ProviderRoutingConfigSummary {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestOverrides: Hashable, Sendable, JSON.Coded {
        public var defaultAction: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.DefaultAction
        public var fields: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields

        public init(defaultAction: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.DefaultAction, fields: OpenRouter.ProviderRoutingConfigSummary.RequestOverrides.Fields) {
            self.defaultAction = defaultAction
            self.fields = fields
        }
    }
}
