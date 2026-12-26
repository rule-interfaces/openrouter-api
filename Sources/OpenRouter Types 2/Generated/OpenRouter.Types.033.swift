public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShadowRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ShadowRuleResponse.Data

        public init(data: OpenRouter.ShadowRuleResponse.Data) {
            self.data = data
        }
    }
}

extension OpenRouter.ShadowRuleResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sourceModel: String
        public var updatedAt: String
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var samplePercent: Int64?
        public var targetByokKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var targetEndpointId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var targetModel: String?

        public init(
            createdAt: String,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            sourceModel: String,
            updatedAt: String,
            workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            samplePercent: Int64? = nil,
            targetByokKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetEndpointId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            targetModel: String? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.id = id
            self.sourceModel = sourceModel
            self.updatedAt = updatedAt
            self.workspaceId = workspaceId
            self.samplePercent = samplePercent
            self.targetByokKeyId = targetByokKeyId
            self.targetEndpointId = targetEndpointId
            self.targetModel = targetModel
        }
    }
}
