public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2
public import OpenRouter_Types_3

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateEndpoint: Hashable, Sendable, JSON.Coded {
        public var declaredParameters: [String]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var modelPermaslug: String
        public var pricing: OpenRouter.PrivateEndpointPricing
        public var providerName: String
        public var settings: OpenRouter.PrivateEndpointSettings
        public var status: OpenRouter.PrivateEndpoint.Status
        public var testedParameters: [String]
        public var upstreamModelId: String
        public var baseUrl: String?
        public var declaredRegion: OpenRouter.PrivateEndpoint.DeclaredRegion?
        public var declaredZdr: Bool?
        public var maxCompletionTokens: Int64?
        public var modelName: String?
        public var modelSlug: String?
        public var providerSlug: String?

        public init(
            declaredParameters: [String],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            modelPermaslug: String,
            pricing: OpenRouter.PrivateEndpointPricing,
            providerName: String,
            settings: OpenRouter.PrivateEndpointSettings,
            status: OpenRouter.PrivateEndpoint.Status,
            testedParameters: [String],
            upstreamModelId: String,
            baseUrl: String? = nil,
            declaredRegion: OpenRouter.PrivateEndpoint.DeclaredRegion? = nil,
            declaredZdr: Bool? = nil,
            maxCompletionTokens: Int64? = nil,
            modelName: String? = nil,
            modelSlug: String? = nil,
            providerSlug: String? = nil
        ) {
            self.declaredParameters = declaredParameters
            self.id = id
            self.modelPermaslug = modelPermaslug
            self.pricing = pricing
            self.providerName = providerName
            self.settings = settings
            self.status = status
            self.testedParameters = testedParameters
            self.upstreamModelId = upstreamModelId
            self.baseUrl = baseUrl
            self.declaredRegion = declaredRegion
            self.declaredZdr = declaredZdr
            self.maxCompletionTokens = maxCompletionTokens
            self.modelName = modelName
            self.modelSlug = modelSlug
            self.providerSlug = providerSlug
        }
    }
}

extension OpenRouter.PrivateEndpoint.DeclaredRegion {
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

extension OpenRouter.PrivateEndpoint.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "active": .active
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .active: "active"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension OpenRouter.PrivateEndpoint {
    public enum DeclaredRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}

extension OpenRouter.PrivateEndpoint {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case disabled
        case other(String)
    }
}
