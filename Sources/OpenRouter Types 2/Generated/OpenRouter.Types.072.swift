public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimGroupPolicyAssignment: Hashable, Sendable, JSON.Coded {
        public var scimGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var scimGroupMappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var budget: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var modelAvailability: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var moderation: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var rateLimit: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            scimGroupId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            scimGroupMappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            budget: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            modelAvailability: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            moderation: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            rateLimit: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.scimGroupId = scimGroupId
            self.scimGroupMappingId = scimGroupMappingId
            self.workspaceId = workspaceId
            self.budget = budget
            self.modelAvailability = modelAvailability
            self.moderation = moderation
            self.rateLimit = rateLimit
        }
    }
}
