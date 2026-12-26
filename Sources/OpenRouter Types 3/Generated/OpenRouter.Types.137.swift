public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerToolEngine: Hashable, Sendable, JSON.Coded {
        public var byok: OpenRouter.ServerToolEngine.Byok
        public var dataRegions: [OpenRouter.ServerToolEngine.DataRegions]
        public var executedBy: OpenRouter.ServerToolEngine.ExecutedBy
        public var name: String
        public var pricing: [OpenRouter.ServerToolPrice]
        public var pricingSource: OpenRouter.ServerToolEngine.PricingSource
        public var defaultMode: String?
        public var id: String?
        public var pricingDocUrl: String?

        public init(
            byok: OpenRouter.ServerToolEngine.Byok,
            dataRegions: [OpenRouter.ServerToolEngine.DataRegions],
            executedBy: OpenRouter.ServerToolEngine.ExecutedBy,
            name: String,
            pricing: [OpenRouter.ServerToolPrice],
            pricingSource: OpenRouter.ServerToolEngine.PricingSource,
            defaultMode: String? = nil,
            id: String? = nil,
            pricingDocUrl: String? = nil
        ) {
            self.byok = byok
            self.dataRegions = dataRegions
            self.executedBy = executedBy
            self.name = name
            self.pricing = pricing
            self.pricingSource = pricingSource
            self.defaultMode = defaultMode
            self.id = id
            self.pricingDocUrl = pricingDocUrl
        }
    }
}

extension OpenRouter.ServerToolEngine.Byok {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "required": .required
            case "optional": .optional
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .required: "required"
        case .optional: "optional"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ServerToolEngine.DataRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "global": .global
            case "europe": .europe
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "global"
        case .europe: "europe"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ServerToolEngine.ExecutedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "provider": .provider
            case "openrouter": .openrouter
            case "client": .client
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provider: "provider"
        case .openrouter: "openrouter"
        case .client: "client"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ServerToolEngine.PricingSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openrouter": .openrouter
            case "provider": .provider
            case "byok": .byok
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openrouter: "openrouter"
        case .provider: "provider"
        case .byok: "byok"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ServerToolEngine {
    public enum Byok: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case required
        case optional
        case none
        case other(String)
    }
}

extension OpenRouter.ServerToolEngine {
    public enum DataRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}

extension OpenRouter.ServerToolEngine {
    public enum ExecutedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provider
        case openrouter
        case client
        case other(String)
    }
}

extension OpenRouter.ServerToolEngine {
    public enum PricingSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openrouter
        case provider
        case byok
        case none
        case other(String)
    }
}
