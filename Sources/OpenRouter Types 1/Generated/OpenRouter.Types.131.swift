public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalUser: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var isActive: Bool
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: String

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, isActive: Bool, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, user: String) {
            self.createdAt = createdAt
            self.isActive = isActive
            self.updatedAt = updatedAt
            self.user = user
        }
    }
}
