public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelsCountResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.ModelsCountResponse.Data

        public init(data: OpenRouter.ModelsCountResponse.Data) {
            self.data = data
        }
    }
}

extension OpenRouter.ModelsCountResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var count: Int64

        public init(count: Int64) {
            self.count = count
        }
    }
}
