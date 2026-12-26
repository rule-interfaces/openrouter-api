public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityWebhookDestination: Hashable, Sendable, JSON.Coded {
        public var broadcastGenerationCost: Bool
        public var broadcastGenerationCostAllocation: Bool
        public var broadcastGenerationIdentity: Bool
        public var broadcastGenerationRequestContext: Bool
        public var config: OpenRouter.ObservabilityWebhookDestination.Config
        public var createdAt: String
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var privacyMode: Bool
        public var regions: [OpenRouter.ObservabilityWebhookDestination.Regions]
        public var samplingRate: Double
        public let type: OpenRouter.ObservabilityWebhookDestination.TypeValue
        public var updatedAt: String
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var apiKeyHashes: [String]?
        public var filterRules: OpenRouter.ObservabilityFilterRulesConfig?
        public var name: String?

        public init(
            broadcastGenerationCost: Bool,
            broadcastGenerationCostAllocation: Bool,
            broadcastGenerationIdentity: Bool,
            broadcastGenerationRequestContext: Bool,
            config: OpenRouter.ObservabilityWebhookDestination.Config,
            createdAt: String,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            privacyMode: Bool,
            regions: [OpenRouter.ObservabilityWebhookDestination.Regions],
            samplingRate: Double,
            updatedAt: String,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            apiKeyHashes: [String]? = nil,
            filterRules: OpenRouter.ObservabilityFilterRulesConfig? = nil,
            name: String? = nil
        ) {
            self.broadcastGenerationCost = broadcastGenerationCost
            self.broadcastGenerationCostAllocation = broadcastGenerationCostAllocation
            self.broadcastGenerationIdentity = broadcastGenerationIdentity
            self.broadcastGenerationRequestContext = broadcastGenerationRequestContext
            self.config = config
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.privacyMode = privacyMode
            self.regions = regions
            self.samplingRate = samplingRate
            self.updatedAt = updatedAt
            self.workspaceId = workspaceId
            self.apiKeyHashes = apiKeyHashes
            self.filterRules = filterRules
            self.name = name
            self.type = .webhook
        }

        private init(
            broadcastGenerationCost: Bool,
            broadcastGenerationCostAllocation: Bool,
            broadcastGenerationIdentity: Bool,
            broadcastGenerationRequestContext: Bool,
            config: OpenRouter.ObservabilityWebhookDestination.Config,
            createdAt: String,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            privacyMode: Bool,
            regions: [OpenRouter.ObservabilityWebhookDestination.Regions],
            samplingRate: Double,
            type: OpenRouter.ObservabilityWebhookDestination.TypeValue,
            updatedAt: String,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            apiKeyHashes: [String]?,
            filterRules: OpenRouter.ObservabilityFilterRulesConfig?,
            name: String?
        ) {
            self.broadcastGenerationCost = broadcastGenerationCost
            self.broadcastGenerationCostAllocation = broadcastGenerationCostAllocation
            self.broadcastGenerationIdentity = broadcastGenerationIdentity
            self.broadcastGenerationRequestContext = broadcastGenerationRequestContext
            self.config = config
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.privacyMode = privacyMode
            self.regions = regions
            self.samplingRate = samplingRate
            self.type = type
            self.updatedAt = updatedAt
            self.workspaceId = workspaceId
            self.apiKeyHashes = apiKeyHashes
            self.filterRules = filterRules
            self.name = name
        }
    }
}

extension OpenRouter.ObservabilityWebhookDestination.Config.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POST": .post
            case "PUT": .put
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .post: "POST"
        case .put: "PUT"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ObservabilityWebhookDestination.Config {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case put
        case other(String)
    }
}

extension OpenRouter.ObservabilityWebhookDestination.Regions {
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

extension OpenRouter.ObservabilityWebhookDestination.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ObservabilityWebhookDestination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var headers: [String: String]?
        public var method: OpenRouter.ObservabilityWebhookDestination.Config.Method?

        public init(url: String, headers: [String: String]? = nil, method: OpenRouter.ObservabilityWebhookDestination.Config.Method? = nil) {
            self.url = url
            self.headers = headers
            self.method = method
        }
    }
}

extension OpenRouter.ObservabilityWebhookDestination {
    public enum Regions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}

extension OpenRouter.ObservabilityWebhookDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhook
    }
}
