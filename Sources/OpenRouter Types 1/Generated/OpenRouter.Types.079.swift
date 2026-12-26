public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletePrivateEndpointResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.DeletePrivateEndpointResponse.Data

        public init(data: OpenRouter.DeletePrivateEndpointResponse.Data) {
            self.data = data
        }
    }
}

extension OpenRouter.DeletePrivateEndpointResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}
