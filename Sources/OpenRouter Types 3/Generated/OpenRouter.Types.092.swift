public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PresetWithDesignatedVersion: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: String
        public var name: String
        public var slug: String
        public var status: OpenRouter.PresetWithDesignatedVersion.Status
        public var updatedAt: String
        public var creatorUserId: String?
        public var description: String?
        public var designatedVersionId: String?
        public var statusUpdatedAt: String?
        public var workspaceId: String?
        public var designatedVersion: OpenRouter.PresetDesignatedVersion?

        public init(
            createdAt: String,
            id: String,
            name: String,
            slug: String,
            status: OpenRouter.PresetWithDesignatedVersion.Status,
            updatedAt: String,
            creatorUserId: String? = nil,
            description: String? = nil,
            designatedVersionId: String? = nil,
            statusUpdatedAt: String? = nil,
            workspaceId: String? = nil,
            designatedVersion: OpenRouter.PresetDesignatedVersion? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.slug = slug
            self.status = status
            self.updatedAt = updatedAt
            self.creatorUserId = creatorUserId
            self.description = description
            self.designatedVersionId = designatedVersionId
            self.statusUpdatedAt = statusUpdatedAt
            self.workspaceId = workspaceId
            self.designatedVersion = designatedVersion
        }
    }
}

extension OpenRouter.PresetWithDesignatedVersion.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disabled": .disabled
            case "archived": .archived
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disabled: "disabled"
        case .archived: "archived"
        case .other(let value): value
        }
    }
}

extension OpenRouter.PresetWithDesignatedVersion {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case archived
        case other(String)
    }
}
