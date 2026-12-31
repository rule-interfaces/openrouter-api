public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateEndpointActivation: Hashable, Sendable, JSON.Coded {
        public var workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.workspaceId = workspaceId
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivateEndpointPricing: Hashable, Sendable, JSON.Coded {
        public var completion: String
        public var prompt: String
        public var cacheRead: String?
        public var cacheWrite: String?

        public init(completion: String, prompt: String, cacheRead: String? = nil, cacheWrite: String? = nil) {
            self.completion = completion
            self.prompt = prompt
            self.cacheRead = cacheRead
            self.cacheWrite = cacheWrite
        }
    }
}
