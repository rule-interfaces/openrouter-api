public import Coder
import Coder_Macros
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityS3Destination: Hashable, Sendable, JSON.Coded {
        public var broadcastGenerationCost: Bool
        public var broadcastGenerationCostAllocation: Bool
        public var broadcastGenerationIdentity: Bool
        public var broadcastGenerationRequestContext: Bool
        public var config: OpenRouter.ObservabilityS3Destination.Config
        public var createdAt: String
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var privacyMode: Bool
        public var regions: [OpenRouter.ObservabilityS3Destination.Regions]
        public var samplingRate: Double
        public let type: OpenRouter.ObservabilityS3Destination.TypeValue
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
            config: OpenRouter.ObservabilityS3Destination.Config,
            createdAt: String,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            privacyMode: Bool,
            regions: [OpenRouter.ObservabilityS3Destination.Regions],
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
            self.type = .s3
        }

        private init(
            broadcastGenerationCost: Bool,
            broadcastGenerationCostAllocation: Bool,
            broadcastGenerationIdentity: Bool,
            broadcastGenerationRequestContext: Bool,
            config: OpenRouter.ObservabilityS3Destination.Config,
            createdAt: String,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            privacyMode: Bool,
            regions: [OpenRouter.ObservabilityS3Destination.Regions],
            samplingRate: Double,
            type: OpenRouter.ObservabilityS3Destination.TypeValue,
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

extension OpenRouter.ObservabilityS3Destination.Config.AuthMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "access_keys": .accessKeys
            case "iam_role": .iamRole
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .accessKeys: "access_keys"
        case .iamRole: "iam_role"
        case .other(let value): value
        }
    }
}

extension OpenRouter.ObservabilityS3Destination.Config.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "cloudflare_r2": .cloudflareR2
            case "gcs": .gcs
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .cloudflareR2: "cloudflare_r2"
        case .gcs: "gcs"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension OpenRouter.ObservabilityS3Destination.Config {
    public enum AuthMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case accessKeys
        case iamRole
        case other(String)
    }
}

extension OpenRouter.ObservabilityS3Destination.Config {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case cloudflareR2
        case gcs
        case other
        case otherValue(String)
    }
}

extension OpenRouter.ObservabilityS3Destination.Regions {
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

extension OpenRouter.ObservabilityS3Destination.TypeValue {
    public var description: String { rawValue }
}

extension OpenRouter.ObservabilityS3Destination {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        @Named("bucketName")
        public var bucketName: String
        @Named("accessKeyId")
        public var accessKeyId: String?
        @Named("authMode")
        public var authMode: OpenRouter.ObservabilityS3Destination.Config.AuthMode?
        public var endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("externalId")
        public var externalId: String?
        public var headers: [String: String]?
        @Named("pathTemplate")
        public var pathTemplate: String?
        public var prefix: String?
        public var provider: OpenRouter.ObservabilityS3Destination.Config.Provider?
        public var region: String?
        @Named("roleArn")
        public var roleArn: String?
        @Named("secretAccessKey")
        public var secretAccessKey: String?
        @Named("sessionToken")
        public var sessionToken: String?

        public init(
            bucketName: String,
            accessKeyId: String? = nil,
            authMode: OpenRouter.ObservabilityS3Destination.Config.AuthMode? = nil,
            endpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            externalId: String? = nil,
            headers: [String: String]? = nil,
            pathTemplate: String? = nil,
            prefix: String? = nil,
            provider: OpenRouter.ObservabilityS3Destination.Config.Provider? = nil,
            region: String? = nil,
            roleArn: String? = nil,
            secretAccessKey: String? = nil,
            sessionToken: String? = nil
        ) {
            self.bucketName = bucketName
            self.accessKeyId = accessKeyId
            self.authMode = authMode
            self.endpoint = endpoint
            self.externalId = externalId
            self.headers = headers
            self.pathTemplate = pathTemplate
            self.prefix = prefix
            self.provider = provider
            self.region = region
            self.roleArn = roleArn
            self.secretAccessKey = secretAccessKey
            self.sessionToken = sessionToken
        }
    }
}

extension OpenRouter.ObservabilityS3Destination {
    public enum Regions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}

extension OpenRouter.ObservabilityS3Destination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}
