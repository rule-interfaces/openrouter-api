public import JSON
public import JSON_Macros
public import OpenRouter_Types_1

extension OpenRouter {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoGenerationUsage: Hashable, Sendable, JSON.Coded {
        public var cost: Double?
        public var isByok: Bool?

        public init(cost: Double? = nil, isByok: Bool? = nil) {
            self.cost = cost
            self.isByok = isByok
        }
    }
}
