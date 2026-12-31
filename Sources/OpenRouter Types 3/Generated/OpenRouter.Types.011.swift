public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBYOKKeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: OpenRouter.BYOKKey

        public init(data: OpenRouter.BYOKKey) {
            self.data = data
        }
    }
}
