public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBYOKKeysResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.BYOKKey]
        public var totalCount: Int64

        public init(data: [OpenRouter.BYOKKey], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBYOKKeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.BYOKKey

        public init(data: OpenRouter.BYOKKey) {
            self.data = data
        }
    }
}

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetBYOKKeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.BYOKKey

        public init(data: OpenRouter.BYOKKey) {
            self.data = data
        }
    }
}
