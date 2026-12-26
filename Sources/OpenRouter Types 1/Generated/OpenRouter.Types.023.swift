public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteBYOKKeyResponse: Hashable, Sendable, JSON.Coded {
        public let deleted: OpenRouter.DeleteBYOKKeyResponse.Deleted

        public init() {
            self.deleted = .`true`
        }

        private init(deleted: OpenRouter.DeleteBYOKKeyResponse.Deleted) {
            self.deleted = deleted
        }
    }
}

extension OpenRouter.DeleteBYOKKeyResponse.Deleted {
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

extension OpenRouter.DeleteBYOKKeyResponse {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
