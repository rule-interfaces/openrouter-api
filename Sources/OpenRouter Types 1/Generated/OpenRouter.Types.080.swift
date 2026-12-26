public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteProviderRoutingConfigResponse: Hashable, Sendable, JSON.Coded {
        public let deleted: OpenRouter.DeleteProviderRoutingConfigResponse.Deleted
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
            self.deleted = .`true`
        }

        private init(deleted: OpenRouter.DeleteProviderRoutingConfigResponse.Deleted, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.deleted = deleted
            self.id = id
        }
    }
}

extension OpenRouter.DeleteProviderRoutingConfigResponse.Deleted {
    public static var coder: OpenRouter.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension OpenRouter.DeleteProviderRoutingConfigResponse {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
