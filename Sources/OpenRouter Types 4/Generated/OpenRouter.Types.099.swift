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
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProviderRoutingConfig: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var models: [String: [OpenRouter.ProviderRoutingConfig.Models]]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var problems: [OpenRouter.ProviderRoutingProblem]
        public var problemsTruncated: Bool
        public var `default`: [OpenRouter.ProviderRoutingConfig.Default]?
        public var requestOverrides: OpenRouter.ProviderRoutingConfig.RequestOverrides?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            models: [String: [OpenRouter.ProviderRoutingConfig.Models]],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            problems: [OpenRouter.ProviderRoutingProblem],
            problemsTruncated: Bool,
            default: [OpenRouter.ProviderRoutingConfig.Default]? = nil,
            requestOverrides: OpenRouter.ProviderRoutingConfig.RequestOverrides? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.models = models
            self.updatedAt = updatedAt
            self.workspaceId = workspaceId
            self.problems = problems
            self.problemsTruncated = problemsTruncated
            self.`default` = `default`
            self.requestOverrides = requestOverrides
        }
    }
}

extension OpenRouter.ProviderRoutingConfig.Default.Provider.TypeValue {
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

extension OpenRouter.ProviderRoutingConfig.Default.Provider {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfig.Default.Split.SplitValue.TypeValue {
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

extension OpenRouter.ProviderRoutingConfig.Default.Split.SplitValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfig.Default.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitValue: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var share: Int64
        public var type: OpenRouter.ProviderRoutingConfig.Default.Split.SplitValue.TypeValue

        public init(provider: String, share: Int64, type: OpenRouter.ProviderRoutingConfig.Default.Split.SplitValue.TypeValue) {
            self.provider = provider
            self.share = share
            self.type = type
        }
    }
}

extension OpenRouter.ProviderRoutingConfig.Default {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["provider", "type"]) { return .provider(try OpenRouter.ProviderRoutingConfig.Default.Provider.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["split"]) { return .split(try OpenRouter.ProviderRoutingConfig.Default.Split.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .provider(let value): try OpenRouter.ProviderRoutingConfig.Default.Provider.coder.json(value)
                case .split(let value): try OpenRouter.ProviderRoutingConfig.Default.Split.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ProviderRoutingConfig.Default {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var type: OpenRouter.ProviderRoutingConfig.Default.Provider.TypeValue

        public init(provider: String, type: OpenRouter.ProviderRoutingConfig.Default.Provider.TypeValue) {
            self.provider = provider
            self.type = type
        }
    }
}

extension OpenRouter.ProviderRoutingConfig.Default {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var split: [OpenRouter.ProviderRoutingConfig.Default.Split.SplitValue]

        public init(split: [OpenRouter.ProviderRoutingConfig.Default.Split.SplitValue]) {
            self.split = split
        }
    }
}

extension OpenRouter.ProviderRoutingConfig.Models.Provider.TypeValue {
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

extension OpenRouter.ProviderRoutingConfig.Models.Provider {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfig.Models.Split.SplitValue.TypeValue {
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

extension OpenRouter.ProviderRoutingConfig.Models.Split.SplitValue {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case byok
        case onprem
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfig.Models.Split {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitValue: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var share: Int64
        public var type: OpenRouter.ProviderRoutingConfig.Models.Split.SplitValue.TypeValue

        public init(provider: String, share: Int64, type: OpenRouter.ProviderRoutingConfig.Models.Split.SplitValue.TypeValue) {
            self.provider = provider
            self.share = share
            self.type = type
        }
    }
}

extension OpenRouter.ProviderRoutingConfig.Models {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenRouter.has(json, ["provider", "type"]) { return .provider(try OpenRouter.ProviderRoutingConfig.Models.Provider.coder.parse(json: json)) }
                if json.isObject && OpenRouter.has(json, ["split"]) { return .split(try OpenRouter.ProviderRoutingConfig.Models.Split.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .provider(let value): try OpenRouter.ProviderRoutingConfig.Models.Provider.coder.json(value)
                case .split(let value): try OpenRouter.ProviderRoutingConfig.Models.Split.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenRouter.ProviderRoutingConfig.Models {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Provider: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var type: OpenRouter.ProviderRoutingConfig.Models.Provider.TypeValue

        public init(provider: String, type: OpenRouter.ProviderRoutingConfig.Models.Provider.TypeValue) {
            self.provider = provider
            self.type = type
        }
    }
}

extension OpenRouter.ProviderRoutingConfig.Models {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Split: Hashable, Sendable, JSON.Coded {
        public var split: [OpenRouter.ProviderRoutingConfig.Models.Split.SplitValue]

        public init(split: [OpenRouter.ProviderRoutingConfig.Models.Split.SplitValue]) {
            self.split = split
        }
    }
}

extension OpenRouter.ProviderRoutingConfig.RequestOverrides.DefaultAction {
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

extension OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderAllowFallbacks {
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

extension OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderIgnore {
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

extension OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderOnly {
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

extension OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderOrder {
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

extension OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderSort {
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

extension OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields {
    public enum ProviderAllowFallbacks: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields {
    public enum ProviderIgnore: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields {
    public enum ProviderOnly: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields {
    public enum ProviderOrder: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields {
    public enum ProviderSort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfig.RequestOverrides {
    public enum DefaultAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ignore
        case reject
        case other(String)
    }
}

extension OpenRouter.ProviderRoutingConfig.RequestOverrides {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        @Named("provider.allow_fallbacks")
        public var providerAllowFallbacks: OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderAllowFallbacks?
        @Named("provider.ignore")
        public var providerIgnore: OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderIgnore?
        @Named("provider.only")
        public var providerOnly: OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderOnly?
        @Named("provider.order")
        public var providerOrder: OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderOrder?
        @Named("provider.sort")
        public var providerSort: OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderSort?

        public init(
            providerAllowFallbacks: OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderAllowFallbacks? = nil,
            providerIgnore: OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderIgnore? = nil,
            providerOnly: OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderOnly? = nil,
            providerOrder: OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderOrder? = nil,
            providerSort: OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields.ProviderSort? = nil
        ) {
            self.providerAllowFallbacks = providerAllowFallbacks
            self.providerIgnore = providerIgnore
            self.providerOnly = providerOnly
            self.providerOrder = providerOrder
            self.providerSort = providerSort
        }
    }
}

extension OpenRouter.ProviderRoutingConfig {
    public enum Default: Hashable, Sendable, JSON.Coded {
        indirect case provider(OpenRouter.ProviderRoutingConfig.Default.Provider)
        indirect case split(OpenRouter.ProviderRoutingConfig.Default.Split)
        case other(JSON)
    }
}

extension OpenRouter.ProviderRoutingConfig {
    public enum Models: Hashable, Sendable, JSON.Coded {
        indirect case provider(OpenRouter.ProviderRoutingConfig.Models.Provider)
        indirect case split(OpenRouter.ProviderRoutingConfig.Models.Split)
        case other(JSON)
    }
}

extension OpenRouter.ProviderRoutingConfig {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestOverrides: Hashable, Sendable, JSON.Coded {
        public var defaultAction: OpenRouter.ProviderRoutingConfig.RequestOverrides.DefaultAction
        public var fields: OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields

        public init(defaultAction: OpenRouter.ProviderRoutingConfig.RequestOverrides.DefaultAction, fields: OpenRouter.ProviderRoutingConfig.RequestOverrides.Fields) {
            self.defaultAction = defaultAction
            self.fields = fields
        }
    }
}
