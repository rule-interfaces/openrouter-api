public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShadowRuleByokKeyTarget: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var allowedModels: [String]?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, allowedModels: [String]? = nil) {
            self.id = id
            self.name = name
            self.allowedModels = allowedModels
        }
    }
}
