public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimGroup: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var displayName: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var organizationId: String
        public var updatedAt: String
        public var externalId: String?

        public init(createdAt: String, displayName: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, organizationId: String, updatedAt: String, externalId: String? = nil) {
            self.createdAt = createdAt
            self.displayName = displayName
            self.id = id
            self.organizationId = organizationId
            self.updatedAt = updatedAt
            self.externalId = externalId
        }
    }
}
