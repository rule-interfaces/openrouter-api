public import JSON
public import JSON_Macros
public import OpenRouter_Types_1
public import OpenRouter_Types_2

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultSecretListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.VaultSecret]
        public var hasMore: Bool

        public init(data: [OpenRouter.VaultSecret], hasMore: Bool) {
            self.data = data
            self.hasMore = hasMore
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultSecretResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.VaultSecret

        public init(data: OpenRouter.VaultSecret) {
            self.data = data
        }
    }
}
