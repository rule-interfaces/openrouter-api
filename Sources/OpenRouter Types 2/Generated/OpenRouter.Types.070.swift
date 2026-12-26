public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberAssignment: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var guardrailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var organizationId: String
        public var userId: String
        public var assignedBy: String?

        public init(
            createdAt: String,
            guardrailId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            organizationId: String,
            userId: String,
            assignedBy: String? = nil
        ) {
            self.createdAt = createdAt
            self.guardrailId = guardrailId
            self.id = id
            self.organizationId = organizationId
            self.userId = userId
            self.assignedBy = assignedBy
        }
    }
}
