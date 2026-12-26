public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateEndpointListItem: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var modelPermaslug: String
        public var providerName: String
        public var status: OpenRouter.PrivateEndpointListItem.Status
        public var isOwner: Bool
        public var modelName: String?
        public var modelSlug: String?

        public init(
            createdAt: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            modelPermaslug: String,
            providerName: String,
            status: OpenRouter.PrivateEndpointListItem.Status,
            isOwner: Bool,
            modelName: String? = nil,
            modelSlug: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.modelPermaslug = modelPermaslug
            self.providerName = providerName
            self.status = status
            self.isOwner = isOwner
            self.modelName = modelName
            self.modelSlug = modelSlug
        }
    }
}

extension OpenRouter.PrivateEndpointListItem.Status {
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

extension OpenRouter.PrivateEndpointListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case disabled
        case other(String)
    }
}
