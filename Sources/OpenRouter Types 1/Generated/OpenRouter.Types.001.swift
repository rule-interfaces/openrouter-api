public import JSON
public import JSON_Macros

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteApiKeyTagResponse: Hashable, Sendable, JSON.Coded {
        public let deleted: OpenRouter.DeleteApiKeyTagResponse.Deleted
        public var removedFromKeyCount: Int64

        public init(removedFromKeyCount: Int64) {
            self.removedFromKeyCount = removedFromKeyCount
            self.deleted = .`true`
        }

        private init(deleted: OpenRouter.DeleteApiKeyTagResponse.Deleted, removedFromKeyCount: Int64) {
            self.deleted = deleted
            self.removedFromKeyCount = removedFromKeyCount
        }
    }
}

extension OpenRouter.DeleteApiKeyTagResponse.Deleted {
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

extension OpenRouter.DeleteApiKeyTagResponse {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
