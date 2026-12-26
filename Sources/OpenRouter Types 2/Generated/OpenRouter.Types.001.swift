public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActivityResponse: Hashable, Sendable, JSON.Coded {
        public var data: [OpenRouter.ActivityItem]

        public init(data: [OpenRouter.ActivityItem]) {
            self.data = data
        }
    }
}
