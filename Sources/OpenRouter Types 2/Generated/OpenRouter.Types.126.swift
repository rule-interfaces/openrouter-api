public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedPrivateEndpoint: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var modelPermaslug: String
        public var providerName: String
        public var status: OpenRouter.ManagedPrivateEndpoint.Status
        public var modelName: String?
        public var modelSlug: String?
        public var declaredRegion: OpenRouter.ManagedPrivateEndpoint.DeclaredRegion?
        public var declaredZdr: Bool?
        public var maxCompletionTokens: Int64?

        public init(
            createdAt: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            modelPermaslug: String,
            providerName: String,
            status: OpenRouter.ManagedPrivateEndpoint.Status,
            modelName: String? = nil,
            modelSlug: String? = nil,
            declaredRegion: OpenRouter.ManagedPrivateEndpoint.DeclaredRegion? = nil,
            declaredZdr: Bool? = nil,
            maxCompletionTokens: Int64? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.modelPermaslug = modelPermaslug
            self.providerName = providerName
            self.status = status
            self.modelName = modelName
            self.modelSlug = modelSlug
            self.declaredRegion = declaredRegion
            self.declaredZdr = declaredZdr
            self.maxCompletionTokens = maxCompletionTokens
        }
    }
}

extension OpenRouter.ManagedPrivateEndpoint.Status {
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

extension OpenRouter.ManagedPrivateEndpoint.DeclaredRegion {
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

extension OpenRouter.ManagedPrivateEndpoint {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case disabled
        case other(String)
    }
}

extension OpenRouter.ManagedPrivateEndpoint {
    public enum DeclaredRegion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case europe
        case us
        case other(String)
    }
}
